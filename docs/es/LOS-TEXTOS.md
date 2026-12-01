# Los textos

Golvellius habla en japon&eacute;s con su propia fuente: 100 dibujos en `b6:BCC2` (hiragana, katakana, el dakuten y el punto), y los nombres en letras latinas (`tools/textos.py`). Aqu&iacute; est&aacute;n **todos**: lo que dice cada persona, las **63 pistas** de las casas (cada pantalla dice cu&aacute;l se lee en la suya; la 0x3F es una al azar) y el final. Traducidos a mano.

Tres pistas, la 0x03, la 0x05 y la 0x2D, no las pide ninguna pantalla: solo se leen si las saca la casa de la pista al azar (`b4:8358`, `R & 0x3F` sin dejar el 0x3F), y esa casa es una entrada escondida de la pantalla 0x34 que pide exactamente 30 espadazos y 500 cuadros quieto sin espada. Una de ellas es la que avisa de que WINKLE te da la contrase&ntilde;a.

| Qui&eacute;n / pantallas | Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|---|
| RANDAR | ぼくは RANDAR。<br>150 FIND くれたら<br>きみの パワー を<br>いっぱいに して<br>あげるよ。 | I'm RANDAR. Give me 150 FIND<br>and I'll fill up<br>your POWER. | Soy RANDAR. Si me das 150 FIND<br>te lleno<br>el POWER. |
| DINA | わたしは DINA。<br>もし あなたが<br>POWER を くれるんなら<br>FINDを ふやして<br>あげるわよ。 | I'm DINA. If you give me<br>some POWER,<br>I'll increase your FIND. | Soy DINA. Si me das<br>POWER,<br>te subo el FIND. |
| ENNY | わたしは ENNYよ。<br>あなたの POWERを<br>ふやして あげます。<br>でも すこしだけ<br>FINDを もらうわよ。 | I'm ENNY.<br>I'll increase your POWER,<br>but I'll take<br>a little FIND. | Soy ENNY.<br>Te subo el POWER,<br>pero me quedo<br>un poco de FIND. |
| WINKLE | わたしは WINKLE。<br>これが あなたの<br>パスワード です。<br>しっかり メモして<br>おきなさい。 | I'm WINKLE.<br>This is your<br>password.<br>Write it down<br>carefully. | Soy WINKLE.<br>Esta es tu<br>contraseña.<br>Apúntala<br>bien. |
| Pista 0x00 (0x81) | アイテムを とるには<br>FINDが いる。 | To take an item<br>you need FIND. | Para coger un objeto<br>hace falta FIND. |
| Pista 0x01 (0x82) | はかばで てきを ころせ。 | Kill the enemies in the graveyard. | Mata a los enemigos del cementerio. |
| Pista 0x02 (0x83) | どうくつに はいるまえに<br>くつをはいて ゆきなさい。 | Before entering the cave,<br>put your shoes on. | Antes de entrar en la cueva,<br>ponte las botas. |
| Pista 0x03 (solo al azar en 0x34) | POWERがなくなると<br>RANDARに あえば<br>いいよ。 | When your POWER runs out,<br>go and see<br>RANDAR. | Cuando te quedes sin POWER,<br>ve a ver<br>a RANDAR. |
| Pista 0x04 (0x68) | かわを わたりたくば<br>DESVAを たおせ。 | If you want to cross the river,<br>defeat DESVA. | Si quieres cruzar el río,<br>vence a DESVA. |
| Pista 0x05 (solo al azar en 0x34) | WINKLEに あえば<br>パスワードを おしえて<br>くれるよ。 | If you see WINKLE,<br>she'll tell you<br>your password. | Si ves a WINKLE,<br>te dirá<br>tu contraseña. |
| Pista 0x06 (0x2E) | れんがに いわのある<br>ところで けんを<br>なんども だせ。 | Where there are rocks<br>among bricks, swing<br>your sword many times. | Donde hay rocas<br>entre ladrillos, da<br>muchos espadazos. |
| Pista 0x07 (0x53) | ほそい いきどまりの<br>かべをけんで つけ。 | Strike the wall of the<br>narrow dead end with your sword. | Golpea con la espada la pared<br>del callejón estrecho. |
| Pista 0x08 (0x5F) | つよくなるまで このはしは<br>わたるな。 | Don't cross this bridge<br>until you are strong. | No cruces este puente<br>hasta que seas fuerte. |
| Pista 0x09 (0x46) | POWERが へったら<br>ENNYに あえ。 | When your POWER drops,<br>go and see ENNY. | Cuando te baje el POWER,<br>ve a ver a ENNY. |
| Pista 0x0A (0x33) | いわをこわさずに てきを<br>ころさないと<br>JESPAの どうくつは<br>ひらかれない。 | JESPA's cave won't open<br>unless you kill the enemies<br>without breaking the rocks. | La cueva de JESPA no se abre<br>si no matas a los enemigos<br>sin romper las rocas. |
| Pista 0x0B (0x50) | CYPAを たおしたら<br>みちを つくって あげよう。 | Defeat CYPA<br>and I'll make a path for you. | Vence a CYPA<br>y te abriré un camino. |
| Pista 0x0C (0x06) | はかいしを つけば<br>いろいろ でるよ。 | Strike the gravestones<br>and all sorts of things come out. | Golpea las lápidas<br>y saldrán muchas cosas. |
| Pista 0x0D (0x09) | なにか あると おもった_<br>なにも ないよ。 | Thought there was something here?<br>There's nothing. | ¿Creías que aquí había algo?<br>No hay nada. |
| Pista 0x0E (0x0C) | このきたが JESPAの<br>どうくつだ。<br>さあ いきなさい。 | JESPA's cave<br>is north of here.<br>Now go. | La cueva de JESPA<br>está al norte de aquí.<br>Venga, ve. |
| Pista 0x0F (0x0D) | HAIDEEの どうくつは<br>はるか なんとうにある。 | HAIDEE's cave is<br>far to the south-east. | La cueva de HAIDEE está<br>muy al sureste. |
| Pista 0x10 (0x13) | FOTHBUSは おおきな<br>もりに いる。 | FOTHBUS lives in the<br>great forest. | FOTHBUS está en el<br>gran bosque. |
| Pista 0x11 (0x14) | ここより にしは ひろく<br>けわしい。まよわないように。 | West of here it is wide<br>and rough. Don't get lost. | Al oeste de aquí es extenso<br>y abrupto. No te pierdas. |
| Pista 0x12 (0x16) | ソードは もう<br>みつけたかい_ | Have you found<br>the sword yet? | ¿Ya has encontrado<br>la espada? |
| Pista 0x13 (0x1A) | パワーの MAXは<br>もう ふえない。 | Your POWER MAX<br>won't go up any more. | Tu POWER MAX<br>ya no sube más. |
| Pista 0x14 (0x1D) | こんなとこで やすんで<br>ないの! | Don't go resting<br>in a place like this! | ¡No te pongas a descansar<br>en un sitio como este! |
| Pista 0x15 (0x20) | TALBURを たおしたら<br>いわを どけて あげる。 | Defeat TALBUR<br>and I'll move the rock for you. | Vence a TALBUR<br>y te quitaré la roca. |
| Pista 0x16 (0x36) | FINDが ほしかったら<br>DINAに あうことね。 | If you want FIND,<br>go and see DINA. | Si quieres FIND,<br>ve a ver a DINA. |
| Pista 0x17 (0x25) | GOLVELLIUSの<br>どうくつは かわを<br>とおらなければ いけない。 | To get to GOLVELLIUS's<br>cave you have to<br>go through the river. | Para llegar a la cueva<br>de GOLVELLIUS<br>hay que pasar por el río. |
| Pista 0x18 (0x2B) | FINDのMAXが<br>5000よりおおくなったら<br>あるきまわってみてごらん。 | When your FIND MAX<br>goes over 5000,<br>try walking around. | Cuando tu FIND MAX<br>pase de 5000,<br>prueba a dar vueltas. |
| Pista 0x19 (0x2D) | もりの めいろに いっぽん<br>だけ はえる きを つけ。 | In the forest maze, strike the<br>only tree that grows there. | En el laberinto del bosque, golpea<br>el único árbol que crece. |
| Pista 0x1A (0x31) | うみに かかる はしの<br>さきで けんをだせ。 | Swing your sword at the end<br>of the bridge over the sea. | Da espadazos al final<br>del puente sobre el mar. |
| Pista 0x1B (0x37) | FINDが すくないのね。<br>ふやして あげる。 | You're short of FIND.<br>I'll give you some. | Andas escaso de FIND.<br>Te doy un poco. |
| Pista 0x1C (0x38) | はしは このかわを<br>ひだりに いった ところに<br>ある。 | The bridge is<br>left along<br>this river. | El puente está<br>siguiendo este río<br>hacia la izquierda. |
| Pista 0x1D (0x3C) | このまま きたへ のぼれ。 | Keep going north. | Sigue hacia el norte. |
| Pista 0x1E (0x42) | いけの ほとりに ある<br>きを つけ。 | Strike the tree<br>on the shore of the pond. | Golpea el árbol<br>de la orilla del estanque. |
| Pista 0x1F (0x44) | こんなとこで FIND<br>かせいでないの! | Don't go farming FIND<br>in a place like this! | ¡No te pongas a sacar FIND<br>en un sitio como este! |
| Pista 0x20 (0x45) | さばくに はえる きは<br>あやしい。 | The tree growing in<br>the desert is suspicious. | El árbol que crece en<br>el desierto es sospechoso. |
| Pista 0x21 (0x4A) | FINDの MAXは<br>もう ふえない。 | Your FIND MAX<br>won't go up any more. | Tu FIND MAX<br>ya no sube más. |
| Pista 0x22 (0x4C) | HAIDEEの どうくつは<br>かれきが 7ほん ある<br>ところだ。 | HAIDEE's cave is<br>where there are<br>7 withered trees. | La cueva de HAIDEE está<br>donde hay<br>7 árboles secos. |
| Pista 0x23 (0x57) | きたの かわの<br>でっぱりに いけ。 | Go to the jutting bank<br>of the river to the north. | Ve al saliente<br>del río del norte. |
| Pista 0x24 (0x58) | ゆびわが あれば<br>いわを こわせる。 | With the ring<br>you can break rocks. | Con el anillo<br>puedes romper rocas. |
| Pista 0x25 (0x61) | いろんなところの いわを<br>こわして みたかい | Have you tried breaking<br>rocks in different places? | ¿Has probado a romper<br>rocas en varios sitios? |
| Pista 0x26 (0x6C) | かわが うみに ながれ<br>でているところで<br>なんども けんを だせ。 | Where the river flows<br>into the sea,<br>swing your sword many times. | Donde el río desemboca<br>en el mar,<br>da muchos espadazos. |
| Pista 0x27 (0x6E) | アイテムは ぜんぶ<br>そろっている。<br>さきを いそげ。 | You have all the items.<br>Hurry on. | Ya tienes todos los objetos.<br>Date prisa. |
| Pista 0x28 (0x72) | うみを わたるには<br>くつが いる。 | To cross the sea<br>you need shoes. | Para cruzar el mar<br>hacen falta botas. |
| Pista 0x29 (0x79) | このひがしで<br>10ぴき てきを ころせ。 | East of here,<br>kill 10 enemies. | Al este de aquí,<br>mata 10 enemigos. |
| Pista 0x2A (0x7A) | このにしで<br>10ひき てきを ころせ。 | West of here,<br>kill 10 enemies. | Al oeste de aquí,<br>mata 10 enemigos. |
| Pista 0x2B (0x7B) | 7ほん きの ある<br>ところで それを<br>ぜんぶ つけ。 | Where there are 7 trees,<br>strike<br>every one of them. | Donde hay 7 árboles,<br>golpéalos<br>todos. |
| Pista 0x2C (0x7E) | JESPAの どうくつは<br>うみの むこうの<br>しまに ある。 | JESPA's cave is<br>on the island<br>across the sea. | La cueva de JESPA está<br>en la isla<br>al otro lado del mar. |
| Pista 0x2D (solo al azar en 0x34) | きたにある レンガが<br>おおきな もりの<br>いりぐち だ。 | The bricks to the north<br>are the entrance to<br>the great forest. | Los ladrillos del norte<br>son la entrada<br>del gran bosque. |
| Pista 0x2E (0x88) | キーで プレイするとは<br>かんしん かんしん | Playing with the keyboard,<br>how admirable, how admirable. | Jugar con el teclado,<br>muy bien, muy bien. |
| Pista 0x2F (0x8A) | レンガのうえで けんを<br>ださず あるきまわって<br>ごらん。 | Walk around on the bricks<br>without swinging<br>your sword. | Da vueltas por los ladrillos<br>sin sacar<br>la espada. |
| Pista 0x30 (0x4D) | WALSOの どうくつは<br>なんせいの ほうに<br>ある。 | WALSO's cave is<br>towards the<br>south-west. | La cueva de WALSO está<br>hacia el<br>suroeste. |
| Pista 0x31 (0x69) | CRYSTAL 7は<br>この はるか にしに<br>ある。 | CRYSTAL 7 is<br>far to the<br>west of here. | El CRYSTAL 7 está<br>muy al oeste<br>de aquí. |
| Pista 0x32 (0x6B) | CRYSTALが 7つ<br>そろったら<br>GOLVELLIUSの<br>どうくつに むかえ。 | Once you have<br>the 7 CRYSTALs,<br>head for GOLVELLIUS's<br>cave. | Cuando tengas<br>los 7 CRYSTAL,<br>ve a la cueva<br>de GOLVELLIUS. |
| Pista 0x33 (0x35) | NEXT GAME<br>\BLASTER BURN\ | NEXT GAME<br>"BLASTER BURN" | NEXT GAME<br>"BLASTER BURN" |
| Pista 0x34 (0x63) | KUMIKO LOVE! | KUMIKO LOVE! | KUMIKO LOVE! |
| Pista 0x35 (0x6D) | FINAL JUSTICE<br>GULKAVE<br>GUARDIC | FINAL JUSTICE<br>GULKAVE<br>GUARDIC | FINAL JUSTICE<br>GULKAVE<br>GUARDIC |
| Pista 0x36 (0x75) | DESVAの どうくつは<br>あおい こうもりが<br>まもる。 | DESVA's cave is<br>guarded by<br>blue bats. | La cueva de DESVA<br>la guardan<br>murciélagos azules. |
| Pista 0x37 (0x5D) | やくそう メアは<br>3つまで もてる。 | You can carry up to 3<br>MEA herbs. | Puedes llevar hasta 3<br>hierbas MEA. |
| Pista 0x38 (0x05) | きみは うんが いい! | You're lucky! | ¡Qué suerte tienes! |
| Pista 0x39 (0x52) | やくそう メアは<br>POWERを 4ぶんの1<br>ふっかつ させる。 | A MEA herb<br>restores a quarter<br>of your POWER. | Una hierba MEA<br>te devuelve una cuarta parte<br>del POWER. |
| Pista 0x3A (0x6F) | FOTHBUSの もりに<br>ようこそ! | Welcome to<br>FOTHBUS's forest! | ¡Bienvenido<br>al bosque de FOTHBUS! |
| Pista 0x3B (0x54) | ここを はしのかわりに<br>とおってゆきなさい。 | Go through here<br>instead of a bridge. | Pasa por aquí<br>en vez de por un puente. |
| Pista 0x3C (0x3F) | くつを とりたければ<br>WALSOを たおしなさい。 | If you want the shoes,<br>defeat WALSO. | Si quieres las botas,<br>vence a WALSO. |
| Pista 0x3D (0x19) | こんな ところで<br>PAUSE しないの! | Don't go PAUSING<br>in a place like this! | ¡No hagas PAUSE<br>en un sitio como este! |
| Pista 0x3E (0x87) | FOTHBUSを たおして<br>ここから<br>ひがしに 2<br>きたに 1 | Defeat FOTHBUS,<br>then from here go<br>2 east<br>and 1 north. | Vence a FOTHBUS,<br>y desde aquí ve<br>2 al este<br>y 1 al norte. |

## Los r&oacute;tulos de las cuevas

Al entrar en una cueva (`b4:90C6`) sale *CAVE LEVEL n*, con n = 1 + su jefe, y debajo el nombre del jefe (`b4:9162`). Las cuevas 9 y 10, las que no tienen sala de jefe, llevan el jefe 9 (`b4:913D`), y su puntero es el de **ANOTHER CAVE**, que se pinta encima de la l&iacute;nea de CAVE LEVEL: en esas dos solo se lee *ANOTHER CAVE* (comprobado ejecutando la rutina). La cueva 4, la de entrada, lleva el jefe 8, cuyo puntero es 0x0000: pintar&iacute;a desde la BIOS, pero ninguna pantalla del mundo lleva a la cueva 4 y la partida entra en ella por otro camino (`b7:4157`).

## El final

Al salir de la sala de un jefe con los ocho vencidos (`b4:A4DE`) el banco 6 escribe el final letra a letra sobre sus dibujos (`b6:8008`) y se queda para siempre en `b6:8016`.

| Original | Ingl&eacute;s | Espa&ntilde;ol |
|---|---|---|
| ゴルベリアスは たおれ<br>リーナひめも ぶじ<br>おうこくへ かえり<br>また へいわがもどった。 | GOLVELLIUS fell; Princess Rena returned safe and sound to the kingdom, and peace came back once more. | Golvellius cayó; la princesa Rena volvió sana y salva al reino, y la paz regresó otra vez. |
| ケレシスがななつのクリスタル<br>を ゴルベリアスの<br>しかばねのうえに のせると<br>それは すいこまれるように<br>きえていき<br>しんだはずの<br>ゴルベリアスは<br>いきかえった。 | When Kelesis laid the seven crystals on GOLVELLIUS's corpse, they faded away as if swallowed up, and GOLVELLIUS, who should have been dead, came back to life. | Cuando Kelesis puso los siete cristales sobre el cadáver de Golvellius, desaparecieron como si se los tragara, y Golvellius, que tenía que estar muerto, volvió a la vida. |
| ゴルベリアスは ほんとうは<br>こころ やさしき まもので<br>あったのだが<br>ゴーラスに その こころは<br>ななつの クリスタルに<br>ふういんされて いたのだ。 | In truth GOLVELLIUS was a kind-hearted monster, but Goras had sealed his heart inside the seven crystals. | En realidad Golvellius era un monstruo de buen corazón, pero Goras le había encerrado el corazón en los siete cristales. |
| よみがえった<br>ゴルベリアス は<br>ケレシスの たびの ともを<br>することを けついした。<br>また ウイザードで<br>あった リーナひめも<br>ケレシスのたびに<br>ついてゆくことにした。 | The revived GOLVELLIUS resolved to join Kelesis on his journey. And Princess Rena, who was also a wizard, decided to go along with Kelesis as well. | Golvellius, resucitado, decidió acompañar a Kelesis en su viaje. Y la princesa Rena, que también era hechicera, decidió ir con Kelesis. |
| そして ケレシスたちは<br>ケレシスのほんとうの<br>もくてきであった<br>ヒスザムの やまへと<br>むかった。 | And so Kelesis and his companions headed for Mount Hisuzamu, which had been Kelesis's true goal, | Y así Kelesis y los suyos se dirigieron al monte Hisuzamu, que era el verdadero objetivo de Kelesis, |
| とらわれたケレシスのいもうとを<br>たすけるために・・・・ | to rescue Kelesis's captive sister.... | para rescatar a la hermana de Kelesis, que estaba prisionera.... |
| TO BE<br>CONTINUED | TO BE CONTINUED | TO BE CONTINUED (continuará) |
| ORIGINAL STORY<br>GAME DESIGN<br>PROGRAM<br>GRAPHIC DESIGN<br>PAC FUJISHIMA | ORIGINAL STORY<br>GAME DESIGN<br>PROGRAM<br>GRAPHIC DESIGN<br>PAC FUJISHIMA | ORIGINAL STORY<br>GAME DESIGN<br>PROGRAM<br>GRAPHIC DESIGN<br>PAC FUJISHIMA |
| MUSIC PROGRAM<br>SOUND EFFECT<br>JEMINI HIRONO | MUSIC PROGRAM<br>SOUND EFFECT<br>JEMINI HIRONO | MUSIC PROGRAM<br>SOUND EFFECT<br>JEMINI HIRONO |
| MUSIC COMPOSE<br>MIYAMO<br>TAKE SHANT | MUSIC COMPOSE<br>MIYAMO<br>TAKE SHANT | MUSIC COMPOSE<br>MIYAMO<br>TAKE SHANT |
| SPECIAL THANKS<br>TO<br>KUMIKO SHARP<br>BAK OGMA<br>PFU SHUUI<br>GONGY EDGE<br>JADDIER<br>HOMME OKAZAKI<br>YORIKI<br>AND<br>YOU | SPECIAL THANKS<br>TO<br>KUMIKO SHARP<br>BAK OGMA<br>PFU SHUUI<br>GONGY EDGE<br>JADDIER<br>HOMME OKAZAKI<br>YORIKI<br>AND<br>YOU | SPECIAL THANKS<br>TO<br>KUMIKO SHARP<br>BAK OGMA<br>PFU SHUUI<br>GONGY EDGE<br>JADDIER<br>HOMME OKAZAKI<br>YORIKI<br>AND<br>YOU |
| PRODUCE<br>MOO NIITANI | PRODUCE<br>MOO NIITANI | PRODUCE<br>MOO NIITANI |
| PRESENTED BY<br>COMPILE | PRESENTED BY<br>COMPILE | PRESENTED BY<br>COMPILE |
