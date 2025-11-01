program Cici_Punya_Toko; {program ini dinamakan "Cici punya toko"}
uses crt; {mengatur tampilan yang digunakan dipascal}

var {untuk tempat menyimpan data}
JumlahBuku, JumlahPulpen, JumlahPensil, JumlahPenghapus, JumlahPenggaris : integer;
TotalHarga, Diskon, pajak, potongan,TotalAkhir : real;
JenisPembayaran : string;

begin   {untuk memulai awal bagian program}
clrscr; {membersihkan layar agar outputnya saja yang muncul}

    writeln ('-----Program Cici Punya Toko-----');
    writeln ('Masukkan jumlah pembelian masing-masing barang: ');

     {input jumlah barang}
     write ('masukkan jumlah buku: ');
     readln (JumlahBuku);
     write ('masukksan jumlah pulpen: ');
     readln (JumlahPulpen);
     write ('masukkan jumalah pensil: ');
     readln (JumlahPensil);
     write ('masukkan jumlah penghapus: ');
     readln (JumlahPenghapus);
     write ('masukkan jumlah penggaris: ');
     readln (JumlahPenggaris);

    {Menghitung total harga sebelum diskon,pajak,dan potongan}
       TotalHarga := (JumlahBuku*25000) + (JumlahPulpen*5000) + (JumlahPensil*3000) + (JumlahPenghapus*2000) + (JumlahPenggaris*4000);
       writeln ('total harga sebelum diskon/pajak: Rp', TotalHarga:0:0);
       writeln;

    {IF digunakan di sini karena ada kondisi yang harus dicek}
    {Dalam kasus ini apakah total belanja >= 100.000 untuk mendapatkan diskon}

      if TotalHarga >= 100000 then
       begin 
    {jika kondisi ini benar total >= 100.000 maka pelanggan akan mendapatkan diskon 10%}
         diskon := 0.10*TotalHarga;
      end;

    writeln;
    {setelah mengetahui adanya diskon, kita hitung total sementaranya}
     TotalAkhir := TotalHarga - diskon;

    {meminta penggun memilih jenis pembayaran}
       writeln ('pilih jenis pembayaran (QRIS / Tunai): ');
       readln (JenisPembayaran);

    {IF digunakan kembali karena kita harus memeriksa kondisi jenis pembayaran }   
    {pengguna bisa memilih QRIS,Tunai ataupu yang lain}

      if (JenisPembayaran ='QRIS') then
     begin
     {jika memilih QRIS, maka akan mendapat potongan Rp 5000}
        potongan := 5000;
        pajak := 0;
        writeln ('Anda mendapatkan potongan Rp 5000 karena menggunkan QRIS');   
      end
       else if (JenisPembayaran = 'Tunai')  then
     begin
     {jika memilih tunai, maka mendapatkan pajak 5%}
        potongan := 0;
        pajak := TotalAkhir * 0.05;
        writeln ('pembayaran tunai dikenakan pajak 5% = Rp', pajak:0:0);
      end
       else
     begin 

     {jika pengguna memilih jenis pembayaran yang tidak valid,maka tidak ada potongan/pajak}
       potongan := 0;
       pajak := 0;
       writeln ('Jenis Pembayaran tidak valid, tanpa potongan atau pajak.');
      end;

      writeln;

      {menghitung total akhir yg harus dibayar pelanggan, total akhir= total harga -diskon - potongan + pajak}
        TotalAkhir := TotalAkhir - potongan + pajak;

    writeln ('---------------------------------------------------------');
       writeln ('TotalAkhir yang harus dibayar : Rp', TotalAkhir:0:0);

    writeln ('---------------------------------------------------------');
       writeln ('Terima kasih telah berbelanja di "Cici Punya Toko"!');

 end.  {mengakhiri program}   



    
    


        

    






    