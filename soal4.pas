program DeretFibonacci; {program ini dinamakan "Deret Fibonacci"}
uses crt; {mengatur tampilan yang digunakan dipascal}
var {untuk tempat menyimpan data}
n, i : integer; {n= jumlah suku deret, i= untuk perulangan}
fib1, fib2, fibNext : integer; {fib1 dan fib2 untuk dua suku sebelumnya, fibNext untuk suku berikutnya}
total : longint;  {total untuk menjumlahkan seluruh suku, longint agar dapat menghitung jumlah besar}


 
begin   {untuk memulai awal bagian program}
clrscr; {membersihkan layar agar outputnya saja yang muncul}
  
    {input jumlah suku Fibonacci yang diinginkan penggun}
  write ('Masukkan jumlah suku Fibonacci (n): ');
  readln (n);

    
    {beri nilai awal suku pertama dan kedua }
  fib1 := 0;  
  fib2 := 1;
  total := fib1; {total mulai dari suku pertama}

    {menampilkan informasi awal deret Fibonacci}
      write ('sequence =');

    {jika n lebih dari 0, tampilkan suku pertama}
   if n > 0 then {untuk menampilakan suku 0 jika n paling tidak 1}
   begin
    write (fib1);
  end; 

     {jika n lebih dari 1, tampilakan suku kedua dan tambahkan ke total}
   if n > 1 then
   begin
     write (',',fib2);
     total := total + fib2; {tambahkan suku kedua ke total}
  end;    
   
      {menghitung dan menampilkan suku fibonacci berikutnya dari suku ke-3 sampai ke-n}
   for i := 3 to n do
   begin
       fibNext := fib1 + fib2; {suku berikutnya adalah jumlah 2 suku sebelumnya}
       write (',', fibNext); {tampilkan suku berikutnya}
       total := total + fibNext; {tambahkan suku berikutnya ke total}

      {geser posisi untuk hitungan berikutnya}
        fib1 := fib2;
        fib2 := fibNext;
   end;  
   writeln;

      {menampilkan  total jumlah seluruh suku Fibonacci yang dihasilakan}
    writeln ('total =', total);

    readln;    

 end.  {mengakhiri program}
