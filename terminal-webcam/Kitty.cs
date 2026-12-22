public class Kitty 
{
  private const string Esc = "\u001B";


  public void MoveCursor(int col, int row) {
    string sequence = $"{Esc}[{row};{col}H";
    Write(sequence);
  }
  public void Image(byte[] bytes, int w, int h) {
    // string sequence = 
    // Write(sequence);
    
    string b64 = Convert.ToBase64String(bytes);
    int size = 4096;
    int totalChunks = (int)Math.Ceiling((decimal)b64.Length / size);
    int i = 0;
    
    while(i < totalChunks) {
      
      int start = i * size;
      int length = Math.Min(size, b64.Length - start);

      string part = b64.Substring(start, length);
      bool first = i == 0;
      string sequence;
      string more = i == totalChunks - 1 ? "0" : "1";

      if (first)
        sequence = $"{Esc}_Ga=T,s={w},v={h},m={more};{part}{Esc}\\";
      else
        sequence = $"{Esc}_Gm={more};{part}{Esc}\\";
      
      Write(sequence);

      i++;
    }


  }

  public void Write(string sequence) {
    Console.Write(sequence);
    Console.Out.Flush();
  }

  public void Test() {
    var green = new List<byte>();
    for (int i = 0; i < 200 * 200; i++)
    {
      green.Add(0); //r
      green.Add(255); //g
      green.Add(0); //b
      green.Add(255); //a
    }

    Image(green.ToArray(), 200,200);
  }

}
