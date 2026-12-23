using OpenCvSharp;

public class Webcam
{
  public List<byte> GetBytes(Mat frame)
  {
    var bytes = new List<byte>();
    for (int y = 0; y < frame.Height; y++)
    {
      for (int x = 0; x < frame.Width; x++)
      {

        var pixel = frame.At<Vec3b>(y, x);
        bytes.Add(pixel.Item0);
        bytes.Add(pixel.Item1);
        bytes.Add(pixel.Item2);
        bytes.Add(255);

      }
    }

    return bytes;
  }

  public void SendBytes()
  {
    using var capture = new VideoCapture(0);
    if (!capture.IsOpened())
    {
      Console.WriteLine("Could not open webcam.");
      return;
    }

    var kitty = new Kitty();

    while (true)
    {
      kitty.MoveCursor(0, 0);
      using var frame = new Mat();
      capture.Read(frame);
      var bytes = GetBytes(frame);
      kitty.Image(bytes.ToArray(), frame.Width, frame.Height);
    }
  }
}
