//!1 line by line code chale isey kahte hai synchronous
//!2 jo bhi code async nature ka ho, usey side stack mein bhej do and  agle code ko chalao jo bhi sync nature ka ho, jab bhi saara syn code chal jaaye, tab check karo ki async code complete hua ya nahi and agar wo complete hua ho to usey main stack mein laao and chalao



async function abcd() {
  var blob = await fetch('https://randomuser.me/api/');
  var ans = await blob.json();

  console.log(ans);
  console.log(ans.results[0]);
  console.log(ans.results[0].name);
}

abcd();

