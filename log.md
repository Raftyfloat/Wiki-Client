Salut, hier sammel ich alle meine ToDos und meinen aktuellen Fortschritt wie halt ein Logbuch. 

01/12/2026
Ich habe Bash angefangen zu lernen! Es war ziemlich hart, muss ich aber sagen. Erst diese einrichtung, dann laggte auch noch Hackatime, ach man. Aber jetzt funktioniert alles, hoffentlich auch noch morgen XD. Ich habe heute im grundlegenden einen Client gebaut, der über die Wikipedia API daten anfragt und verarbeitet. (Das braucht keine Keys oder so, viel anfängerfreundlicher als Google oder so)

ToDos:
Ich muss Schleifen einbauen und eine neue Grundordnung erschaffen, damit ich immer was neues suchen kann und auch einfach mitten drin das programm beenden.

KI-Use:
Ich wusste nicht, woher ich diese ganzen parameter bekomme (für das API curl), weil die dokumentation dafür nen ziemlich hohen einstieg hat, also hab ich Claude gefragt, ob es mir sowas wie list, query, prop und so erklärt. grad bei formatversion war ich verwirrt und bei pipelines, aber jetzt verstehe ich beides.

Wichtig für die readme:
Du brauchst jq (auf ubuntu sudo apt install jq), um das programm laufen zu lassen. 

02/12/2026
Eigentlich ist es schon der 03/12/2026, da ich in die Nacht reingearbeitet habe, aber egal, wen interessiert das schon. Ich habe einen commandHandler eingeführt, der nach commands (Wörtern mit / am Anfang) scannt. Ich habe dann den ersten Befehl /back eingebaut, der einen Prozess zurück geht. ich hab auch nen easter egg eingebaut, das aufpoppt, wenn du versuchst, im Hauptmenü /back auszuführen. Als ich dann alles überprüft und getestet habe, ist mir aufgefallen, dass bei meiner Y/n abfrage bei /back sich dann zwei read befehle stacken. Ich hätte auch nicht einfach das read zu input umbennenen können, da das noch bei Y für die ausgabe des texts gebraucht wird. Ich weiß nicht ob das geht, aber das erste read terminieren geht glaube auch ned. Also hab ich ne funktion gebaut, die der commandHandler ist, aber mit der special fähigkeit, dass du das betroffene read spezifizierst und der handler damit anstatt mit input arbeitet. somit kein read stacking mehr, da dieser spezielle handler keins verbaut hat! vielleicht kann man das optimieren, aber aktuell ist es so, ich möchte jetzt auch nicht mehr weiter darüber überlegen, es funktioniert erstmal, und ich möchte nicht mit nem Bug im Hinterkopf einschlafen.

ToDos:
Gucken, ob ich die Handler optimieren kann
Gucken, ob ich die Grundordnung optimieren kann
OPTIMIEREN
Das alles mal eintabben, man erkennt ja voller !Tabs (verneinung von Tabs, also keine Tabs) nicht mal eine einzelne Schleife!

KI-Use:
Wie immer hab ich KI gefragt, wie ich bestimmte Sachen umsetze, wie zum Beispiel den case Befehl, der beide Handler steuert und auch deren return-werte. Ich fands auch interessant, dass bash nicht wie im klassischen Sinne int/float/String hat sondern einfach nur eine Variable, nicht mal Booleans, die sind hier 0 und 1! Wie immer hab ich keine KI zum code generieren genutzt, weil ich das heute im Slack channel #bashed gelesen hatte, alles nur erklären von Funktionen und commands, bin doch noch neu bei bashed und KI ist mein bestes schnellstes anpassbarstes Nachschlagewerk.

03/12/2026
Heute hab ich viel geupdatet und viel zerschossen, wie mans halt macht. Eine neue Sache, zehn neue Fehler. Aber das ist halt der Job auf den ich mich auch eingestellt habe. Ich habe die Schleifen verbessert und dann erfahren, dass man break 2 nutzen kann und sie wieder resettet. Ich habe mit awk Die Ansicht von der Wikipedia Page und mit jq das check up optisch verbessert. Dabei ist mir aufgefallen, dass jq, awk und das normale bash sich wirklich nichts teilen. jq mit ' ist sehr robust, hat aber kein colorcoding mehr. jq mit " zerfällt dir instant. Wenn du in jq beim code nen umbruch machst, kommt der auch in die Visualisierung!? jq kompliliert erst, wenn es gebraucht wird, sodass ich nie am anfang weiß, ob es läuft. jq nutzt bei der Zuteilung von variablen kein = sondern einfach nicht und auch ' statt " und unterstützt kein Colorcoding mitten im Code, sodass du --arg nutzen musst. Ein wirkliches Trauma XD. Und dann noch awk, hier diesmal colorcoding unterstützt, aber " und kein $ und die Filteroptionen werden wie Assembly aufgeschrieben, sodass du später nichts mehr erkennst, oder weißt du jetzt sofort, was versammt nochmal match($0, /^(=+)/) bedeutet? Ich glaube nicht. Selbst Claude war zu dumm dafür, also musste ich dieses Scheiß awk 1,5h lang bauen. Wenigstens kann ich es als pipeline sofort nutzen...

ToDos:
awk und jq Zeilen optimieren (Stichwort Colorcoding vereinheitlichen)
Menüansicht upgraden
Texte verbessern und Wikipageansicht upgraden

KI-Use:
Die war in der mitte ziemlich hoch, weil keiner so richtig dieses Colorcoding und Textmanipulieren verstand. Ich hatte am Anfang copy pasted, hatte aber schlechte Moral und habs dann doch selber gemacht. Wie immer hab ich KI aber über die parameter befragt, grade bei awk und seiner komischen auswahlbezeichnung. Nächstes mal möchte ich aber weniger KI nutzen, das war heute schon lowkey zu viel.

04/12/2026
Ich hab mit jq die Menüansicht geupgraded, aber das suchen ist trotzdem noch doof, das muss ich noch fixen. Aktuell muss ich immer noch den kompletten richtigen Namen vom Artikel eingeben. Ich habe /random eingebaut, es gibt dir dann nen random Artikel. Ich habe die Artikel mit less geupgraded, nun kann ich viel mehr machen z.B. mit / in dem Artikel suchen oder mit Leerzeichen eine Seite weitergehen. Ich habe auch bemerkt, dass Tabellen nicht angezeigt werden wie auch Bilder. Ich habe /help actually nützlich gemacht und /lang "Language" eingebaut, damit kann ich Sprachen wechseln.

ToDos:
Bilder und Tabellen anzeigbar machen
Schleifenordnung verbessern (Stichwort goto)
/lang Sicherheitsupgrade (keine nichtexistenten Sprachen)
Menüsuche upgraden

KI-Use: 
Nicht wirklich viel, meine Claude organisation wurde disabled :/

05/12/2026
Ich habe versucht, tabellen zu implementieren.

ToDo: Farben Bündeln!

06/12/2026
Tschuldige, Wochenende war ziemlich vollgepackt mit Kram, und wer kann sich schon bei einer Runde James Bond - keine Zeit zu sterben noch konzentrieren XD. Ich habe das bündeln der Farben versucht, es ging aber nicht, wahrscheinlich wegen der verschiedenen Formen der Farbabfrage bei jq und awk, ich muss das mal optimieren oder genauergesagt vereinheitlichen. Ich habe mein Windows redesigned und einfach das freeCodeCamp theme in vscode installiert (das ist offiziell!). Ich habe auch mal shellcheck installiert und erstmal crashout gekriegt, weil dieser Leleck nicht meine Dateien gefetched ansehen möchte, sondern nur einzeln, hab erstmal ignore Befehle dahin getan. Ich habe gaaannz viel Kram in Funktionen gebündelt, die werden dann auch mal separiert. Achso, ICH HABE GIT EINGERICHTET!!!!! Es war nicht mal soo schwer, nur am Anfang sehr kraftraubend, weil Gemini mir nicht erklären wollte, welche dieser Tasten Commit, Pull, Push, Remote, etc ich drücken sollte. Aber jetzt ist alles connected und ziemlich stabilo.

ToDos:
mehr Kram bündeln und die Funktionen in andere .sh separieren.
nen README.md machen

KI-Use:
Der Klassiker, hab nichts copy pasted. Hab mir sogar beim shellcheck problem die Sachen im wiki durchgelesen, ich kann noch Recherche betreiben! Darauf bin ich ziemlich stolz!

07/12/2026
Ich habe alles gebündelt. Ich habe das yes/no menü überarbeitet mit einer version, wo man mit pfeiltasten navigiert, viel besser für welche, die es intuitiver möchten. Ich habe auch das Problem gefixt, wo ich alle commands mit return 2 automatisch gesucht habe, weil sofort danach $search oder $titel neu beschrieben wurden und diesmal dann halt mit /help oder /lang. Ich habe auch nen Dummy eingebaut, damit ich help und lang cleared anzeigen konnte, ohne dass danach das andere clear sofort die Nachricht entfernt. Jetzt muss man Enter drücken, um weiterzukommen.

ToDos: 
einfach alle issues auf GitHub abarbeiten, mir fällt grad nichts spezifisches ein.

KI-Use:
Ich hab mir die Escape-Codes ausgegeben.

08/12/2026
Heute habe ich viel geschafft, ich habe einen connection checker gebaut, der die verbindung mit der Wikipedia API überprüft und bei Problemen dieses Problem in verständlicher Textform ausgibt. Dafür habe ich den Page-Output erstmal zwischengespeichert (falls was ankommt), dann den return code in meine neue Error Code funktion gesendet und den text ausgegeben. ich habe auch prevented, dass du etwas suchst, was garnicht existiert. Danach wollte ich die Liste polieren, am Anfang mit metadata, danach ohne, ist also jetzt erstmal ein Prototyp. Aber es funktioniert. Ich habe desweiteren dafür awk genutzt, diese große Scheiße, wirklich. Ich muss von awk umsteigen, das ist einfach nur schlecht. Genau wie jq. Ohne die beiden bräuchte ich DEFINITIV keine KI, aber die Docs über jq und awk sind auch sehr verstreut und sehr... wenig.

KI-Use:
ein neuer Parameter --max-time habe ich genutzt. das klassische "Hey gemini, mein verkackter awk code geht nicht, wo ist das problem? Ja, das Problem ist hier (da ist keins, Gemini ist 24/7 auf drogen)" drama hatte ich natürlich auch, das darf nie fehlen. Heute fand ich schon wieder, dass ich zu viel KI geused habe, hoffe das wird nach der migrierung besser...

ToDos:
Issues auf GitHub beheben
searchList als stable OHNE JQ UND FAAAAAAHKING AAWWKK rausbringen

09/12/2026
Joa, lass mich mal kurz meine commits checken, hab Demenz... ALSO, UFBASSE! Ich habe bei /lang nen Schutz eingebaut, es gibt DNS Fehler aus, wenn ich ne non-existente Sprache einlogge wie /lang Spezi (NORSCH!). Ich bin von searchList mit awk zu ohne awk umgestiegen. Es war alles super, bis ich nen bug entdeckte, so Escape-Codes als string in die Liste gedruckt werden, wenn ich up oder down halte. Es war ein Problem mit dem compilen durch JQ!!!!!! (fick jq!), wodurch sich im read ganz viele escape codes bufferten. Ich habe deswegen jq außerhalb der while schleife platziert und alles lief butterweich! Ich habe eine todo-Liste gemacht mit ganz vielen Dingen, die ich mal machen kann, um Custoom Cliente auf neue höhen zu bringen. Ich habe eine README.md geschrieben, nicht die beste, aber nützlich. Hab mir auch sofort nen chinesischen Bot eingefangen XD. Als letztes habe ich dann ein Snippet bei searchCheck eingebaut, das mich über den Text mit einem Satz aufklärt.

KI-Use:
mal wieder musste mir gemini helfen, aber jetzt mal im ernst: Ich hätte das auch allein hingekriegt. Gemini ist sowieso dumm und kann nichts, aber für so Syntax und Parameter ist es cool. Hoffe, das ist erlaubt, aber glaube schon, weil KI kann gut sein, wenn sie in den richtigen Händen liegt...

ToDos:
Leider wurde dieser Absatz durch Issues auf GitHub und ToDos.md ersetzt, aber ist nicht schlimm, abschied ist auch ein Teil vom Leben... Trauere ich grad im ernst über eine Scheiß Überschrift? XD.

10/12/2026
Ich habe eigentlich heute nichts gemacht, es war 29. dresdner Weihnachtszirkus.

11/12/2026
Stille ~ Aber auch mal Pausen müssen sein

12/12/2026
Morgen, bestimmt!

13/12/2026
Ähhm, nö XD

14/12/2026
Mir gings einfach nur wortwörtlich Scheiße, aber jetzt bin ich da, alles ist eingerichtet und funktioniert

15/12/2026
Ich habe heute das menü endlich eingebaut, es geht auch. Ich habe dann aber nen case rausgestrichen und ab da hat sich dauerhaft menü geöffnet und dadurch dauerhaft selectionToggle gestartet, das immer selectedRow auf 1 gesetzt hat, was zu immer zur 1. Reihe als ausgewählte Antwort führte. Ich hab einfach ne if bei selectionToggle eingebaut. 

KI-Use:
keine :DDDDDD Literally, keine!

ToDos:
Miau miau miau miau... (trauriges Katzenlied) RIP in ehren. ToDos Tab ~ 01/12/2026 - 09/12/2026

20/12/2026
HOLY MOLY HAB ICH VIEL GESCHWÄNZT! Also  wirklich viel! Soviel potential, und es geht alles den Bach herunter. Muss noch für Mathe LK lernen, Geschichte Projekt mal anfangen und dringend mich um mein Praktikum bei SAP kümmern. Achso und Chemie, Englisch und Französisch abgeben. FAAAH. Jedenfalls habe ich jetzt Lesezeichen und search history und sie ist auch bearbeitbar! Nachti! XD

KI-Use:
Hab nach parametern sroffset und srlimit gefragt, das wars. Ich werde immer autonomer, gefällt mir!