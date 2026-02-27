Oinarrizko kontzeptuak eta sarrera



**1. Zer da XQuery, eta zertan desberdintzen da SQL-tik? Eman adibideak konparatzeko.**



Xquery da hizkounza funtzional bat, non query bakoitza expresio batekin errepresentatuta dagoen. Irakurgarria izateko diseinatua. XML datuak kontsultatu ta prozeatzeko.



**SQL-->** Datu baseetarako iseinatuta, taula, errenkada eta zutabeekin lan egiteko prestatuta(eredu erlazionala). Taula edo errenkada/zutabe bat itzuli.

Adibidea:SELECT izena 

FROM Langileak 

WHERE adina > 30;



**XQuery-->** XML-rekin lan egiteko prestatuta,(Datu-egitura hierarkikoekin lan egin.)Beste XML bat, testu edo balio atomikoak itzuli ditzake.

Adibidea:

for $x in doc("langileak.xml")/langileak/langilea

where $x/adina > 30

return $x/izena



**2. Azaldu XQuery adierazpenen sarrera (inpout) eta irteera (output) motak. Adibide praktiko bat eman dezakezu?**

-Normalean **sarrera** XML dokumentu edo XML datu-base bat izaten da.

\-**Irteera:** Xquery adierazpen baten emaitza sekuentzia bat:

&nbsp;		1.XML elementu edo nodo berri bat

&nbsp;		2. Balio atomiko bat(znbaki,string,boolean)

&nbsp;		3.Ezer 

**3. Zeintzuk dira XQuery eta XSLTren arteko desberdintasun nagusiak? Adibide batekin ilustratu.**



\-**XQuery:**Kontsultarako erabili, XML dokumentu handi batetik informazio zehatza ateratzeko. SQL-ren antzekoa FLWR egitura erabili.



\- **XSLT(eraldaketa)**: XML dokumentu bat veste formatu batera eraldatzeko diseinatuta.



**Adibide batekin ilustratuta:**

Sareko denda baten XML katalogoa baduzu:



**XQuery erabiliko zenuke bilaketa hau egiteko:** "Eman 20€ baino gutxiago balio duten liburu guztien izenburuak".



**XSLT erabiliko zenuke ekintza hau egiteko:** "Hartu katalogo osoa eta bihurtu webgune baten diseinura egokitzen den HTML taula bisual batean"



**4. Nola egiten du XQueryren izaera funtzionalak XML datuekin lan egiteko egokia? Eman erabilera kasu bat.**

Hizkuntza funtzionala denez, espresio bakoitzak, balio bat itzultzen du, hau ona da XML-rentzat, XML zuhaitzak errekurtsiboak irelako. Eta izaera funtzional honi esker, XQuery bata bestearen barruan habiaratu(nest) ditzakezu nahi adina aldiz, eta datu egitura konplexuetan ere nabegatu.

**Erabilera kasua:**

Datu-integrazioa. Demagun bi XML fitxategi dituzula: bezeroak.xml eta eskaerak.xml. XQuery-ren izaera funtzionalarekin, erraz habiaratu dezakezu espresio bat (Join bat eginez) bezero bakoitzaren datuak bere eskaerekin lotzeko eta faktura bateratu baten XML egitura berri bat "hegan" sortzeko.

**5. Zeintzuk dira Xquery-k baimentzen dituen ekintzak?**

\- Select egitea atributu eta elementuenak.

\- Join egitea veste dokumentutako elementu eta atributueak.

\- Emaitzari atributu eta erresultadu berriak gehitzea.

\- Datuak modifikatzea

\- Datu berriak kalkulatzea.

\- Emaitza ordenatzea



**Sintaxia eta egitura**



**6. Zein da XQuery programa baten egitura? Prologoaren eta expresioen eginkizunak azaldu.**

XQuery programa bat bi zatiz osatuta dago:



**Prologoa**: Kontsultaren ingurunea definitzen du. Hemen deklaratzen dira izen-espazioak (namespaces), funtzioak, aldagai globalak edo kanpoko fitxategiak.(comment,vocabulari, function, variable)



**Espresioak (Body):** Kontsultaren muina da. Exekutatzen den kodea da, datuak prozesatu eta emaitza itzultzen duena (adibidez, FLWOR adierazpen bat).(result)



Sintaxia eta Egitura

**6. Zein da XQuery programa baten egitura? Prologoaren eta expresioen eginkizunak azaldu.**



Prologoa: Ingurunea definitzen du (izen-espazioak, aldagai globalak, funtzio deklarazioak).



Espresioak (Body): Exekutatuko den kodea, emaitza itzultzen duena.(result)



**7. Sor al dezakezu XML dokumentu bateko liburu guztien izenburuak ateratzen dituen XQuery programa soil bat?**

doc("bib.xml")//book/title



**8. Definitu eta frogatu element(), attribute() eta comment bezalako konstruktore esplizituen erabilera.**

Dinamikoki nodoak sortzeko:



element liburua { "Azken Guda" } -> <liburua>Azken Guda</liburua>



attribute id { "001" } -> id="001"



comment { "Hau oharra da" } -> ``



**9. Idatzi XML dokumentu bati atributu berri bat gehitzen dion XQuery zati bat.**

for $b in //book return element book { attribute kategoria { "Fikzioa" }, $b/\* }



**10. Nola deklaratzen dira izen-espazioak (namespaces) XQuery programa baten prologoan? Eman adibide bat.**

declare namespace nire = "http://nire-esteka.eus";



FLWR Adierazpenak

11\. Zer esan nahi du FLWR XQuery-n, eta nola funtzionatzen du? Eman kontsulta adibide bat.

For, Let, Where, Order by, Return. Iterazioak eta iragazketak egiteko egitura da.

for $b in //book where $b/price > 50 order by $b/title return $b/title



12\. Idatzi XQuery programa bat FLWR erabiliz, urte jakin baten ondoren argitaratutako liburuak eskuratzeko.

for $b in //book where $b/@year > 2015 return $b



13\. Zertan desberdintzen da LET klausula FLWRn FOR-etik? Eman adibideak.



FOR: Iteratu egiten du (elementuz elementu). for $x in (1,2) -> 1 eta gero 2.



LET: Esleitu egiten du (multzo osoa). let $x := (1,2) -> (1,2) sekuentzia osoa aldi bakarrean.



14\. Erakutsi WHERE klausula nola erabili XML nodoak baldintzen arabera iragazteko.

for $x in //product where $x/prezioa < 100 return $x/izena



15\. Erakutsi {}-ren garrantzia Xquery-n. Erakutsi adibide zuzen bat eta beste adibide oker bat {} erabiliz.



Zuzena: <emaitza>{ 5 + 5 }</emaitza> -> <emaitza>10</emaitza>



Okerra: <emaitza> 5 + 5 </emaitza> -> <emaitza> 5 + 5 </emaitza> (testu bezala irakurtzen du).



16\. Azal iezadazu "$x for E-n \[whereP] return C" adierazpena adibideak emanez.

E multzoko elementu bakoitzeko, baldintza betetzen bada, C bueltatzen du. Adib: for $i in (1 to 3) return $i \* 2 -> (2, 4, 6).



17\. Zenbat iterazio izango luke esamolde honek?

Iterazio kopurua liburu bakoitzeko titulu eta egile kopuruaren biderkadura da. Liburu batek 1 titulu eta 2 egile baditu, 2 bider iteratuko du liburu horrentzat.



18\. Azal iezadazu "let $x in E \[where P] return C" adierazpena adibideak emanez.

E multzoa aldagai bati esleitu eta baldintza bakar bat aztertzen du multzo osoarentzat.



19\. FOR eta LET arteko ezberdintasunak.

FOR banakako begizta bat da; LET aldagai esleipen bat da.



20\. Erakutsi ORDER BY klausulak nola funtzionatzen duen. Zein da defektuzko bere balioa?

Emaitzak ordenatzeko. Defektuzkoa: ascending (gorakorra).



Baldintzak eta Konparaketak

21-24. Baldintzak Non Jarri (FOR, WHERE, RETURN)?

Emaitza bera lortu daiteke hiruetan, baina:



FOR: XPath iragazkia (//book\[price < 10]).



WHERE: Baldintza logikoa (where $price < 10).



RETURN: If-else logikoa (if ($price < 10) then ...).



25\. XPath vs LET vs Constructor.



XPath: Datuak bilatzeko.



LET: Datuak prozesatu eta gordetzeko.



Constructor: XML berria eraikitzeko.



26\. Zer egiten du kode honek?

"Hello, World!" esaldia hartu eta karakterez karaktere mozten du amaieraraino, posizio bakoitzeko azpi-kate bat sortuz.



Ariketa Praktikoak

27\. Gutxienez egile bat duen liburu bakoitzeko, lortu izenburua, lehenengo bi egileak eta <et-al/> gehiago badira.



XQuery

for $b in //book\[author]

return <book>

&nbsp; { $b/title }

&nbsp; { $b/author\[position() <= 2] }

&nbsp; { if (count($b/author) > 2) then <et-al/> else () }

</book>

28\. Bibliography.xml eta bn.xml prezio konparaketa.

ISBN bidezko "Join" bat egiten du bi fitxategien artean prezio merkeagoa aurkitzeko.



29\. Egile bakoitzari bere liburuak. Zer egiten du distinct-values()?

distinct-values()-ek bikoiztuak kentzen ditu, egile bakoitza behin bakarrik ager dadin zerrendan.



30-32. Amazon eta BN fitxategien arteko loturak.

Hainbat teknika erakusten dituzte (for habiaratuak, union) fitxategi bietan agertzen diren liburuak eta haien prezioak kudeatzeko.



Prologoa, Funtzioak eta SQL

33\. Nola deklara ditzaket izen-espazio (namespace) desberdinak?

declare namespace pref1 = "url1"; declare namespace pref2 = "url2";



34\. Erabili al dezaket Xquery HTMLn?

Bai, XQuery-k zuzenean HTML egiturak sortu ditzake XML gisa tratatuz.



35-36. Balioztatzea (Strict vs Lax).



Strict: Dena eskemarekin bat etorri behar da.



Lax: Eskeman dagoena balioztatzen du, baina ez du errorerik ematen eskeman ez dagoen zerbaitengatik.



37\. Posible al da XQuery-n funtzioa sortzea?

Bai: declare function local:nire-funtzioa($a as xs:integer) { ... };



38\. Zer egin parametroa sartzen ez bada (kardinalitatea ?)?

Parametrorik ez badago, sekuentzia hutsa () pasatzen da, eta kodeak hori kudeatu behar du (adibidez, balio lehenetsi bat jarriz).



39\. SQL vs XQuery.



FROM (SQL) ≈ FOR (XQuery)



WHERE (SQL) = WHERE (XQuery)



SELECT (SQL) ≈ RETURN (XQuery)

