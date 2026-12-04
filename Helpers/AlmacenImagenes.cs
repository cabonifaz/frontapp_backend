namespace AppFronton.Helpers;

/// <summary>
/// Imágenes subidas por los usuarios. Se guardan en UPLOADS_DIR (en Railway, dentro de un volumen).
/// El nombre empieza por "u{idUsuario}_" para poder borrarlas al eliminar la cuenta.
/// </summary>
public static class AlmacenImagenes
{
    public const string Ruta = "/uploads";
    public const long TamanoMaximo = 8 * 1024 * 1024;
    public const int MaximoPorUsuario = 300;

    public static string Carpeta { get; } = Path.GetFullPath(
        Environment.GetEnvironmentVariable("UPLOADS_DIR") is { Length: > 0 } dir ? dir : "uploads");

    /// <summary>Extensión según los primeros bytes del archivo; null si no es JPG, PNG ni WEBP.</summary>
    public static string? DetectarExtension(ReadOnlySpan<byte> b)
    {
        if (b.Length >= 3 && b[0] == 0xFF && b[1] == 0xD8 && b[2] == 0xFF) return ".jpg";
        if (b.Length >= 8 && b[..8].SequenceEqual(new byte[] { 0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A })) return ".png";
        if (b.Length >= 12 && b[..4].SequenceEqual("RIFF"u8) && b.Slice(8, 4).SequenceEqual("WEBP"u8)) return ".webp";
        return null;
    }

    public static string[] ArchivosDe(int idUsuario) =>
        Directory.Exists(Carpeta) ? Directory.GetFiles(Carpeta, $"u{idUsuario}_*") : [];

    public static void BorrarDeUsuario(int idUsuario)
    {
        foreach (var archivo in ArchivosDe(idUsuario)) File.Delete(archivo);
    }
}
