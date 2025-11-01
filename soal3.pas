program BintangIdamanmu; {program ini dinamakan "Bintang Idamanmu"}
uses crt;  {mengatur tampilan yang digunakan dipascal}
var   {untuk tempat menyimpan data}
i, j : integer; 

begin {untuk memulai awal bagian program}
clrscr; {membersihkan layar agar outputnya saja yang muncul}

   for i:= 1 to 3 do  {perulangan nilai 1 sampai dengan 3}
      begin
   for j:= 1 to i do  {perulangan nilai j dari 1 sampai i, untuk mencetak sejumlah karakter bintang sesuai nilai i}
      begin
         write ('*'); {utuk menampilkan sejumlah karakter bintang}
        end;
       writeln;       {untuk pindah kebaris berikutnya setelah mencetak barisan bintang}
  end;

    for i:= 8 downto 6 do  {perulangan nilai i dari 8 sampai 6 secara menurun}
      begin
    for j:= 1 to i do      {perulangan nilai j dari 1 sampai i, untuk mencetak sejumlah karakter bintang sesuai nilai i}
      begin
         write ('*');      {utuk menampilkan sejumlah karakter bintang}
      end;
       writeln;            {untuk pindah kebaris berikutnya setelah mencetak barisan bintang}
            end;

    for i:= 7 to 8 do      {perulangan nilai i dari 7 sampai 8}
       begin
    for j:= 1 to i do      {perulangan nilai j dari 1 sampai i, untuk mencetak sejumlah karakter bintang sesuai nilai i}
       begin
         write ('*');      {tuk menampilkan sejumlah karakter bintang}
        end;
         writeln;
        end;
        readln;            
      end.  {mengakhiri program} 