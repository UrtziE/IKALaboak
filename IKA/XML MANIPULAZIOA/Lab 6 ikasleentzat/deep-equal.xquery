declare namespace functx = "http://www.functx.com";
declare function functx:sequence-deep-equal
  ( $seq1 as element(author)* ,
    $seq2 as element(author)* )  as xs:boolean {

  every $i in 1 to max((count($seq1),count($seq2)))
  satisfies deep-equal($seq1[$i],$seq2[$i])
 } ;
 declare function functx:sortauth($book as element(book)) as element(author)*{
 for $a in $book/author 
                 	order by $a/last, $a/first
                 	 return $a
 };
 
 <bib>
{
    for $book1 in doc("bibliography.xml")//book
    for  $book2 in doc("bibliography.xml")//book
    let $aut1 := 	functx:sortauth($book1)
    let $aut2 := 	functx:sortauth($book2)
    where $book1 << $book2
    	and not($book1/title = $book2/title)
    	(: comprueba que el sistema comprueba el tipo de los argumentos :)
   	and functx:sequence-deep-equal($aut1, $aut2) 
    return
        <book-pair>
        {$aut1}
            { $book1/title }
            { $book2/title }
        </book-pair>
}
</bib> 


