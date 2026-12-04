using AppFronton.Helpers;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace AppFronton.Controllers;

[ApiController]
[Route("api/imagenes")]
[Authorize]
public class ImagenController : ControllerBase
{
    // POST api/imagenes  (multipart/form-data, campo "file")
    // Devuelve la URL pública de la imagen guardada.
    [HttpPost]
    [RequestSizeLimit(AlmacenImagenes.TamanoMaximo + 64 * 1024)]
    public async Task<IActionResult> Subir(IFormFile? file)
    {
        var idUsuario = JwtHelper.GetUserId(HttpContext);
        if (idUsuario <= 0) return Unauthorized();

        if (file is null || file.Length == 0)
            return BadRequest(new { mensaje = "No se recibió ninguna imagen." });
        if (file.Length > AlmacenImagenes.TamanoMaximo)
            return BadRequest(new { mensaje = "La imagen supera el máximo de 8 MB." });
        if (AlmacenImagenes.ArchivosDe(idUsuario).Length >= AlmacenImagenes.MaximoPorUsuario)
            return BadRequest(new { mensaje = "Alcanzaste el máximo de imágenes de tu cuenta." });

        using var memoria = new MemoryStream();
        await file.CopyToAsync(memoria);
        var datos = memoria.ToArray();

        // El tipo se decide por el contenido, no por el nombre ni el Content-Type que mande el cliente
        var extension = AlmacenImagenes.DetectarExtension(datos);
        if (extension is null)
            return BadRequest(new { mensaje = "Formato no permitido. Usa JPG, PNG o WEBP." });

        var nombre = $"u{idUsuario}_{Guid.NewGuid():N}{extension}";
        Directory.CreateDirectory(AlmacenImagenes.Carpeta);
        await System.IO.File.WriteAllBytesAsync(Path.Combine(AlmacenImagenes.Carpeta, nombre), datos);

        // PUBLIC_BASE_URL, p. ej. https://frontappbackend-production.up.railway.app
        var baseUrl = Environment.GetEnvironmentVariable("PUBLIC_BASE_URL")?.TrimEnd('/');
        if (string.IsNullOrWhiteSpace(baseUrl))
        {
            var esquema = Request.Headers["X-Forwarded-Proto"].FirstOrDefault() ?? Request.Scheme;
            baseUrl = $"{esquema}://{Request.Host}";
        }

        return Ok(new { url = $"{baseUrl}{AlmacenImagenes.Ruta}/{nombre}" });
    }
}
