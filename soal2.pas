Program TebakAngkaRahasia; {program ini dinamakan "Tebak Angka Rahasia}
uses crt; {mengatur tampilan yang digunakan dipascal}
var  {untuk tempat menyimpan data}
  AngkaRahasia, Tebakan : integer; 

begin   {untuk memulai awal bagian program}
clrscr; {membersihkan layar agar outputnya saja yang muncul}

   AngkaRahasia := 5; {menyimpan angka yang akan ditebak}
   {angka rahasia bisa diubah sesuai keinginan}


   {repeat digunakan karena adanya proses perulangan sampai pengguna menebak angka yang benar } 
     repeat 
      write ('masukkan tebakan kamu: '); {pengguna diminta untuk memasukkan tebakan angka}
      readln (Tebakan); {membaca input tebakan dari pengguna}

   {menggunakan IF...else if...else untuk membandingkan Tebakan dengan angka rahasia. Karena terdapat 3 kondisi} 
     if Tebakan > AngkaRahasia then {jika tebakan terlalu besar, tampilkan pesan terlalu besar}
        writeln ('Terlalu besar!')
       else if Tebakan < AngkaRahasia then {jika tebakan lebih kecil dari angka rahasia,tampilkan pesan terlalu kecil}
        writeln ('Terlalu kecil!') 
     else {jika tidak lebih besar dan kecil maka tebakan sama dengan angka rahasia}
        writeln ('Selamat, kamu benar!'); {karena angka tebakn benar maka tampilkan pesan selamat}


     until tebakan = AngkaRahasia; {perulangan berhenti ketika tebakan sudah benar dengan angka rahasia}
          writeln;
           writeln ('Program selesai, Terim kasih sudah bermain');

           readln; {menunggu input sebelum keluar program}
    end.  {mengakhiri program}      

