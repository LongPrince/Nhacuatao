package Model;

public class chitiethdbo {
    chitiethddao cthddao = new chitiethddao();

    public int Them(int mahd, int magoi, long dongia) throws Exception {
        return cthddao.Them(mahd, magoi, dongia);
    }
}