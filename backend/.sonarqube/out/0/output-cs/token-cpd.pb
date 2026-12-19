…}
`/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Services/UserService.cs
	namespace

 	
TaskManagement


 
.

 
Api

 
.

 
Services

 %
;

% &
public 
	interface 
IUserService 
{ 
Task 
< 	
UserDto	 
> 
GetByIdAsync 
( 
int "
userId# )
,) *
CancellationToken+ <
cancellationToken= N
=O P
defaultQ X
)X Y
;Y Z
Task 
< 	
UserDto	 
> 
UpdateProfileAsync $
($ %
int% (
userId) /
,/ 0 
UpdateProfileRequest1 E
requestF M
,M N
CancellationTokenO `
cancellationTokena r
=s t
defaultu |
)| }
;} ~
Task 
< 	
AuthResponse	 
> 
ChangePasswordAsync *
(* +
int+ .
userId/ 5
,5 6!
ChangePasswordRequest7 L
requestM T
,T U
CancellationTokenV g
cancellationTokenh y
=z {
default	| É
)
É Ñ
;
Ñ Ö
Task 
< 	
IReadOnlyList	 
< 
UserDto 
> 
>  
GetUsersAsync! .
(. /
string/ 5
?5 6
search7 =
,= >
CancellationToken? P
cancellationTokenQ b
=c d
defaulte l
)l m
;m n
Task 
DeleteUserAsync	 
( 
int 
userId #
,# $
int% (
requestedByUserId) :
,: ;
CancellationToken< M
cancellationTokenN _
=` a
defaultb i
)i j
;j k
} 
public 
sealed 
class 
UserService 
:  !
IUserService" .
{ 
private 
readonly 
AppDbContext !
_db" %
;% &
private 
readonly 
IPasswordHasher $
_passwordHasher% 4
;4 5
private 
readonly 
ITokenService "
_tokenService# 0
;0 1
private   
readonly   
ILogger   
<   
UserService   (
>  ( )
_logger  * 1
;  1 2
private!! 
readonly!!  
IRealtimeConnections!! )
	_realtime!!* 3
;!!3 4
public## 

UserService## 
(## 
AppDbContext$$ 
db$$ 
,$$ 
IPasswordHasher%% 
passwordHasher%% &
,%%& '
ITokenService&& 
tokenService&& "
,&&" #
ILogger'' 
<'' 
UserService'' 
>'' 
logger'' #
,''# $ 
IRealtimeConnections(( 
realtime(( %
)((% &
{)) 
_db** 
=** 
db** 
??** 
throw** 
new** !
ArgumentNullException** 3
(**3 4
nameof**4 :
(**: ;
db**; =
)**= >
)**> ?
;**? @
_passwordHasher++ 
=++ 
passwordHasher++ (
??++) +
throw++, 1
new++2 5!
ArgumentNullException++6 K
(++K L
nameof++L R
(++R S
passwordHasher++S a
)++a b
)++b c
;++c d
_tokenService,, 
=,, 
tokenService,, $
??,,% '
throw,,( -
new,,. 1!
ArgumentNullException,,2 G
(,,G H
nameof,,H N
(,,N O
tokenService,,O [
),,[ \
),,\ ]
;,,] ^
_logger-- 
=-- 
logger-- 
??-- 
throw-- !
new--" %!
ArgumentNullException--& ;
(--; <
nameof--< B
(--B C
logger--C I
)--I J
)--J K
;--K L
	_realtime.. 
=.. 
realtime.. 
??.. 
throw..  %
new..& )!
ArgumentNullException..* ?
(..? @
nameof..@ F
(..F G
realtime..G O
)..O P
)..P Q
;..Q R
}// 
public11 

async11 
Task11 
<11 
UserDto11 
>11 
GetByIdAsync11 +
(11+ ,
int11, /
userId110 6
,116 7
CancellationToken118 I
cancellationToken11J [
=11\ ]
default11^ e
)11e f
{22 
var33 
user33 
=33 
await33 
_db33 
.33 
Users33 "
.33" #
AsNoTracking33# /
(33/ 0
)330 1
.331 2 
SingleOrDefaultAsync332 F
(33F G
u33G H
=>33I K
u33L M
.33M N
Id33N P
==33Q S
userId33T Z
,33Z [
cancellationToken33\ m
)33m n
??44 
throw44 
UserNotFound44 !
(44! "
userId44" (
)44( )
;44) *
return66 
UserDto66 
.66 

FromEntity66 !
(66! "
user66" &
)66& '
;66' (
}77 
public99 

async99 
Task99 
<99 
UserDto99 
>99 
UpdateProfileAsync99 1
(991 2
int992 5
userId996 <
,99< = 
UpdateProfileRequest99> R
request99S Z
,99Z [
CancellationToken99\ m
cancellationToken99n 
=
99Ä Å
default
99Ç â
)
99â ä
{:: !
ArgumentNullException;; 
.;; 
ThrowIfNull;; )
(;;) *
request;;* 1
);;1 2
;;;2 3
var== 
user== 
=== 
await== 
	FindAsync== "
(==" #
userId==# )
,==) *
cancellationToken==+ <
)==< =
;=== >
user>> 
.>> 
FullName>> 
=>> 
request>> 
.>>  
FullName>>  (
.>>( )
Trim>>) -
(>>- .
)>>. /
;>>/ 0
await??  
SaveUserChangesAsync?? "
(??" #
cancellationToken??# 4
)??4 5
;??5 6
returnAA 
UserDtoAA 
.AA 

FromEntityAA !
(AA! "
userAA" &
)AA& '
;AA' (
}BB 
publicDD 

asyncDD 
TaskDD 
<DD 
AuthResponseDD "
>DD" #
ChangePasswordAsyncDD$ 7
(DD7 8
intDD8 ;
userIdDD< B
,DDB C!
ChangePasswordRequestDDD Y
requestDDZ a
,DDa b
CancellationTokenDDc t
cancellationToken	DDu Ü
=
DDá à
default
DDâ ê
)
DDê ë
{EE !
ArgumentNullExceptionFF 
.FF 
ThrowIfNullFF )
(FF) *
requestFF* 1
)FF1 2
;FF2 3
varHH 
userHH 
=HH 
awaitHH 
	FindAsyncHH "
(HH" #
userIdHH# )
,HH) *
cancellationTokenHH+ <
)HH< =
;HH= >
ifJJ 

(JJ 
!JJ 
_passwordHasherJJ 
.JJ 
VerifyJJ #
(JJ# $
requestJJ$ +
.JJ+ ,
CurrentPasswordJJ, ;
,JJ; <
userJJ= A
.JJA B
PasswordHashJJB N
)JJN O
)JJO P
{KK 	
throwLL 
newLL 
BadRequestExceptionLL )
(LL) *
$strLL* N
)LLN O
;LLO P
}MM 	
ifOO 

(OO 
_passwordHasherOO 
.OO 
VerifyOO "
(OO" #
requestOO# *
.OO* +
NewPasswordOO+ 6
,OO6 7
userOO8 <
.OO< =
PasswordHashOO= I
)OOI J
)OOJ K
{PP 	
throwQQ 
newQQ 
BadRequestExceptionQQ )
(QQ) *
$strQQ* i
)QQi j
;QQj k
}RR 	
userTT 
.TT 
PasswordHashTT 
=TT 
_passwordHasherTT +
.TT+ ,
HashTT, 0
(TT0 1
requestTT1 8
.TT8 9
NewPasswordTT9 D
)TTD E
;TTE F
userUU 
.UU 
TokenVersionUU 
++UU 
;UU 
awaitVV  
SaveUserChangesAsyncVV "
(VV" #
cancellationTokenVV# 4
)VV4 5
;VV5 6
_loggerXX 
.XX 
PasswordChangedXX 
(XX  
userXX  $
.XX$ %
IdXX% '
)XX' (
;XX( )
	_realtimeYY 
.YY 
CloseAllYY 
(YY 
userYY 
.YY  
IdYY  "
)YY" #
;YY# $
var[[ 
([[ 
token[[ 
,[[ 
	expiresAt[[ 
)[[ 
=[[  
_tokenService[[! .
.[[. /
CreateToken[[/ :
([[: ;
user[[; ?
)[[? @
;[[@ A
return\\ 
new\\ 
AuthResponse\\ 
(\\  
token\\  %
,\\% &
	expiresAt\\' 0
,\\0 1
UserDto\\2 9
.\\9 :

FromEntity\\: D
(\\D E
user\\E I
)\\I J
)\\J K
;\\K L
}]] 
public__ 

async__ 
Task__ 
<__ 
IReadOnlyList__ #
<__# $
UserDto__$ +
>__+ ,
>__, -
GetUsersAsync__. ;
(__; <
string__< B
?__B C
search__D J
,__J K
CancellationToken__L ]
cancellationToken__^ o
=__p q
default__r y
)__y z
{`` 
varaa 
usersaa 
=aa 
_dbaa 
.aa 
Usersaa 
.aa 
AsNoTrackingaa *
(aa* +
)aa+ ,
;aa, -
ifcc 

(cc 
!cc 
stringcc 
.cc 
IsNullOrWhiteSpacecc &
(cc& '
searchcc' -
)cc- .
)cc. /
{dd 	
varee 
termee 
=ee 
searchee 
.ee 
Trimee "
(ee" #
)ee# $
;ee$ %
usersff 
=ff 
usersff 
.ff 
Whereff 
(ff  
uff  !
=>ff" $
uff% &
.ff& '
FullNameff' /
.ff/ 0
Containsff0 8
(ff8 9
termff9 =
)ff= >
||ff? A
uffB C
.ffC D
EmailffD I
.ffI J
ContainsffJ R
(ffR S
termffS W
)ffW X
)ffX Y
;ffY Z
}gg 	
returnii 
awaitii 
usersii 
.jj 
OrderByjj 
(jj 
ujj 
=>jj 
ujj 
.jj 
FullNamejj $
)jj$ %
.kk 
Takekk 
(kk 
$numkk 
)kk 
.ll 
Selectll 
(ll 
ull 
=>ll 
newll 
UserDtoll $
(ll$ %
ull% &
.ll& '
Idll' )
,ll) *
ull+ ,
.ll, -
FullNamell- 5
,ll5 6
ull7 8
.ll8 9
Emailll9 >
,ll> ?
ull@ A
.llA B
RolellB F
.llF G
ToStringllG O
(llO P
)llP Q
,llQ R
ullS T
.llT U
	CreatedAtllU ^
)ll^ _
)ll_ `
.mm 
ToListAsyncmm 
(mm 
cancellationTokenmm *
)mm* +
;mm+ ,
}nn 
publicpp 

asyncpp 
Taskpp 
DeleteUserAsyncpp %
(pp% &
intpp& )
userIdpp* 0
,pp0 1
intpp2 5
requestedByUserIdpp6 G
,ppG H
CancellationTokenppI Z
cancellationTokenpp[ l
=ppm n
defaultppo v
)ppv w
{qq 
ifrr 

(rr 
userIdrr 
==rr 
requestedByUserIdrr '
)rr' (
{ss 	
throwtt 
newtt 
BadRequestExceptiontt )
(tt) *
$strtt* O
)ttO P
;ttP Q
}uu 	
varww 
userww 
=ww 
awaitww 
	FindAsyncww "
(ww" #
userIdww# )
,ww) *
cancellationTokenww+ <
)ww< =
;ww= >
ifxx 

(xx 
userxx 
.xx 
Rolexx 
==xx 
UserRolexx !
.xx! "
Adminxx" '
)xx' (
{yy 	
throwzz 
newzz 
ForbiddenExceptionzz (
(zz( )
$strzz) O
)zzO P
;zzP Q
}{{ 	
user}} 
.}} 
TokenVersion}} 
++}} 
;}} 
_db~~ 
.~~ 
Users~~ 
.~~ 
Remove~~ 
(~~ 
user~~ 
)~~ 
;~~ 
await  
SaveUserChangesAsync "
(" #
cancellationToken# 4
)4 5
;5 6
_logger
ÅÅ 
.
ÅÅ 
UserDeleted
ÅÅ 
(
ÅÅ 
user
ÅÅ  
.
ÅÅ  !
Id
ÅÅ! #
,
ÅÅ# $
requestedByUserId
ÅÅ% 6
)
ÅÅ6 7
;
ÅÅ7 8
	_realtime
ÇÇ 
.
ÇÇ 
CloseAll
ÇÇ 
(
ÇÇ 
user
ÇÇ 
.
ÇÇ  
Id
ÇÇ  "
)
ÇÇ" #
;
ÇÇ# $
}
ÉÉ 
private
ää 
async
ää 
Task
ää "
SaveUserChangesAsync
ää +
(
ää+ ,
CancellationToken
ää, =
cancellationToken
ää> O
)
ääO P
{
ãã 
try
åå 
{
çç 	
await
éé 
_db
éé 
.
éé 
SaveChangesAsync
éé &
(
éé& '
cancellationToken
éé' 8
)
éé8 9
;
éé9 :
}
èè 	
catch
êê 
(
êê *
DbUpdateConcurrencyException
êê +
)
êê+ ,
{
ëë 	
throw
íí 
new
íí 
ConflictException
íí '
(
íí' (
$str
íí( l
)
ííl m
;
íím n
}
ìì 	
}
îî 
private
ññ 
async
ññ 
Task
ññ 
<
ññ 
User
ññ 
>
ññ 
	FindAsync
ññ &
(
ññ& '
int
ññ' *
userId
ññ+ 1
,
ññ1 2
CancellationToken
ññ3 D
cancellationToken
ññE V
)
ññV W
=>
ññX Z
await
óó 
_db
óó 
.
óó 
Users
óó 
.
óó "
SingleOrDefaultAsync
óó ,
(
óó, -
u
óó- .
=>
óó/ 1
u
óó2 3
.
óó3 4
Id
óó4 6
==
óó7 9
userId
óó: @
,
óó@ A
cancellationToken
óóB S
)
óóS T
??
óóU W
throw
óóX ]
UserNotFound
óó^ j
(
óój k
userId
óók q
)
óóq r
;
óór s
private
ôô 
static
ôô 
NotFoundException
ôô $
UserNotFound
ôô% 1
(
ôô1 2
int
ôô2 5
userId
ôô6 <
)
ôô< =
=>
ôô> @
new
ôôA D
(
ôôD E
$"
ôôE G
$str
ôôG L
{
ôôL M
userId
ôôM S
}
ôôS T
$str
ôôT c
"
ôôc d
)
ôôd e
;
ôôe f
}öö ê6
a/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Services/TokenService.cs
	namespace		 	
TaskManagement		
 
.		 
Api		 
.		 
Services		 %
;		% &
public 
	interface 
ITokenService 
{ 
( 
string 
Token 
, 
DateTime 
ExpiresAtUtc (
)( )
CreateToken* 5
(5 6
User6 :
user; ?
)? @
;@ A
} 
public 
sealed 
class 
JwtTokenService #
:$ %
ITokenService& 3
{ 
private 
readonly 

JwtOptions 
_options  (
;( )
private 
readonly 
TimeProvider !
_timeProvider" /
;/ 0
public 

JwtTokenService 
( 
IOptions #
<# $

JwtOptions$ .
>. /
options0 7
,7 8
TimeProvider9 E
timeProviderF R
)R S
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
options* 1
)1 2
;2 3
_options 
= 
options 
. 
Value  
??! #
throw$ )
new* -!
ArgumentNullException. C
(C D
nameofD J
(J K
optionsK R
)R S
)S T
;T U
_timeProvider 
= 
timeProvider $
??% '
throw( -
new. 1!
ArgumentNullException2 G
(G H
nameofH N
(N O
timeProviderO [
)[ \
)\ ]
;] ^
} 
public 

( 
string 
Token 
, 
DateTime "
ExpiresAtUtc# /
)/ 0
CreateToken1 <
(< =
User= A
userB F
)F G
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
user* .
). /
;/ 0
var!! 
now!! 
=!! 
_timeProvider!! 
.!!  
	GetUtcNow!!  )
(!!) *
)!!* +
.!!+ ,
UtcDateTime!!, 7
;!!7 8
var"" 
expires"" 
="" 
now"" 
."" 

AddMinutes"" $
(""$ %
_options""% -
.""- .
ExpiryMinutes"". ;
)""; <
;""< =
var$$ 
claims$$ 
=$$ 
new$$ 
[$$ 
]$$ 
{%% 	
new&& 
Claim&& 
(&& #
JwtRegisteredClaimNames&& -
.&&- .
Sub&&. 1
,&&1 2
user&&3 7
.&&7 8
Id&&8 :
.&&: ;
ToString&&; C
(&&C D
System&&D J
.&&J K
Globalization&&K X
.&&X Y
CultureInfo&&Y d
.&&d e
InvariantCulture&&e u
)&&u v
)&&v w
,&&w x
new'' 
Claim'' 
('' #
JwtRegisteredClaimNames'' -
.''- .
Email''. 3
,''3 4
user''5 9
.''9 :
Email'': ?
)''? @
,''@ A
new(( 
Claim(( 
((( #
JwtRegisteredClaimNames(( -
.((- .
Name((. 2
,((2 3
user((4 8
.((8 9
FullName((9 A
)((A B
,((B C
new)) 
Claim)) 
()) 
AuthClaimTypes)) $
.))$ %
Role))% )
,))) *
user))+ /
.))/ 0
Role))0 4
.))4 5
ToString))5 =
())= >
)))> ?
)))? @
,))@ A
new** 
Claim** 
(** 
AuthClaimTypes** $
.**$ %
TokenVersion**% 1
,**1 2
user**3 7
.**7 8
TokenVersion**8 D
.**D E
ToString**E M
(**M N
System**N T
.**T U
Globalization**U b
.**b c
CultureInfo**c n
.**n o
InvariantCulture**o 
)	** Ä
)
**Ä Å
,
**Å Ç
new++ 
Claim++ 
(++ #
JwtRegisteredClaimNames++ -
.++- .
Jti++. 1
,++1 2
Guid++3 7
.++7 8
NewGuid++8 ?
(++? @
)++@ A
.++A B
ToString++B J
(++J K
)++K L
)++L M
,++M N
},, 	
;,,	 

var.. 
credentials.. 
=.. 
new.. 
SigningCredentials.. 0
(..0 1
new//  
SymmetricSecurityKey// $
(//$ %
Encoding//% -
.//- .
UTF8//. 2
.//2 3
GetBytes//3 ;
(//; <
_options//< D
.//D E
Key//E H
)//H I
)//I J
,//J K
SecurityAlgorithms00 
.00 

HmacSha25600 )
)00) *
;00* +
var22 
token22 
=22 
new22 
JwtSecurityToken22 (
(22( )
issuer33 
:33 
_options33 
.33 
Issuer33 #
,33# $
audience44 
:44 
_options44 
.44 
Audience44 '
,44' (
claims55 
:55 
claims55 
,55 
	notBefore66 
:66 
now66 
,66 
expires77 
:77 
expires77 
,77 
signingCredentials88 
:88 
credentials88  +
)88+ ,
;88, -
return:: 
(:: 
new:: #
JwtSecurityTokenHandler:: +
(::+ ,
)::, -
.::- .

WriteToken::. 8
(::8 9
token::9 >
)::> ?
,::? @
expires::A H
)::H I
;::I J
};; 
}<< 
public?? 
static?? 
class?? 
AuthClaimTypes?? "
{@@ 
publicAA 

constAA 
stringAA 
UserIdAA 
=AA  #
JwtRegisteredClaimNamesAA! 8
.AA8 9
SubAA9 <
;AA< =
publicBB 

constBB 
stringBB 
NameBB 
=BB #
JwtRegisteredClaimNamesBB 6
.BB6 7
NameBB7 ;
;BB; <
publicCC 

constCC 
stringCC 
RoleCC 
=CC 
$strCC %
;CC% &
publicDD 

constDD 
stringDD 
TokenVersionDD $
=DD% &
$strDD' +
;DD+ ,
}EE ÂÉ
`/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Services/TaskService.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Services %
;% &
public 
	interface 
ITaskService 
{ 
Task 
< 	
PagedResult	 
< 
TaskDto 
> 
> 
GetTasksAsync ,
(, -
	TaskQuery- 6
query7 <
,< =
CancellationToken> O
cancellationTokenP a
=b c
defaultd k
)k l
;l m
Task 
< 	

TaskExport	 
> 
ExportTasksAsync %
(% &
	TaskQuery& /
query0 5
,5 6
CancellationToken7 H
cancellationTokenI Z
=[ \
default] d
)d e
;e f
Task 
< 	
TaskDto	 
> 
GetTaskAsync 
( 
int "
taskId# )
,) *
CancellationToken+ <
cancellationToken= N
=O P
defaultQ X
)X Y
;Y Z
Task 
< 	
TaskDto	 
> 
CreateTaskAsync !
(! "
CreateTaskRequest" 3
request4 ;
,; <
CancellationToken= N
cancellationTokenO `
=a b
defaultc j
)j k
;k l
Task 
< 	
TaskDto	 
> 
UpdateTaskAsync !
(! "
int" %
taskId& ,
,, -
UpdateTaskRequest. ?
request@ G
,G H
CancellationTokenI Z
cancellationToken[ l
=m n
defaulto v
)v w
;w x
Task 
< 	
TaskDto	 
> 
UpdateStatusAsync #
(# $
int$ '
taskId( .
,. /#
UpdateTaskStatusRequest0 G
requestH O
,O P
CancellationTokenQ b
cancellationTokenc t
=u v
defaultw ~
)~ 
;	 Ä
Task   
DeleteTaskAsync  	 
(   
int   
taskId   #
,  # $
CancellationToken  % 6
cancellationToken  7 H
=  I J
default  K R
)  R S
;  S T
Task"" 
<"" 	
IReadOnlyList""	 
<"" 
ActivityDto"" "
>""" #
>""# $
GetActivityAsync""% 5
(""5 6
int""6 9
taskId"": @
,""@ A
CancellationToken""B S
cancellationToken""T e
=""f g
default""h o
)""o p
;""p q
}## 
public.. 
sealed.. 
class.. 
TaskService.. 
:..  !
ITaskService.." .
{// 
private00 
readonly00 
AppDbContext00 !
_db00" %
;00% &
private11 
readonly11 
ICurrentUser11 !
_currentUser11" .
;11. /
private22 
readonly22 
TimeProvider22 !
_timeProvider22" /
;22/ 0
private33 
readonly33 
ILogger33 
<33 
TaskService33 (
>33( )
_logger33* 1
;331 2
private44 
readonly44 
ITaskNotifier44 "
	_notifier44# ,
;44, -
public66 

TaskService66 
(66 
AppDbContext77 
db77 
,77 
ICurrentUser88 
currentUser88  
,88  !
TimeProvider99 
timeProvider99 !
,99! "
ILogger:: 
<:: 
TaskService:: 
>:: 
logger:: #
,::# $
ITaskNotifier;; 
notifier;; 
);; 
{<< 
_db== 
=== 
db== 
??== 
throw== 
new== !
ArgumentNullException== 3
(==3 4
nameof==4 :
(==: ;
db==; =
)=== >
)==> ?
;==? @
_currentUser>> 
=>> 
currentUser>> "
??>># %
throw>>& +
new>>, /!
ArgumentNullException>>0 E
(>>E F
nameof>>F L
(>>L M
currentUser>>M X
)>>X Y
)>>Y Z
;>>Z [
_timeProvider?? 
=?? 
timeProvider?? $
????% '
throw??( -
new??. 1!
ArgumentNullException??2 G
(??G H
nameof??H N
(??N O
timeProvider??O [
)??[ \
)??\ ]
;??] ^
_logger@@ 
=@@ 
logger@@ 
??@@ 
throw@@ !
new@@" %!
ArgumentNullException@@& ;
(@@; <
nameof@@< B
(@@B C
logger@@C I
)@@I J
)@@J K
;@@K L
	_notifierAA 
=AA 
notifierAA 
??AA 
throwAA  %
newAA& )!
ArgumentNullExceptionAA* ?
(AA? @
nameofAA@ F
(AAF G
notifierAAG O
)AAO P
)AAP Q
;AAQ R
}BB 
privateDD 
DateTimeDD 
UtcNowDD 
=>DD 
_timeProviderDD ,
.DD, -
	GetUtcNowDD- 6
(DD6 7
)DD7 8
.DD8 9
UtcDateTimeDD9 D
;DDD E
privateFF 
DateTimeFF 
TodayUtcFF 
=>FF  
UtcNowFF! '
.FF' (
DateFF( ,
;FF, -
publicII 

constII 
intII 
MaxExportRowsII "
=II# $
$numII% )
;II) *
publicKK 

asyncKK 
TaskKK 
<KK 
PagedResultKK !
<KK! "
TaskDtoKK" )
>KK) *
>KK* +
GetTasksAsyncKK, 9
(KK9 :
	TaskQueryKK: C
queryKKD I
,KKI J
CancellationTokenKKK \
cancellationTokenKK] n
=KKo p
defaultKKq x
)KKx y
{LL !
ArgumentNullExceptionMM 
.MM 
ThrowIfNullMM )
(MM) *
queryMM* /
)MM/ 0
;MM0 1
varOO 
tasksOO 
=OO 
FilterTasksOO 
(OO  
queryOO  %
)OO% &
;OO& '
varPP 

totalCountPP 
=PP 
awaitPP 
tasksPP $
.PP$ %

CountAsyncPP% /
(PP/ 0
cancellationTokenPP0 A
)PPA B
;PPB C
varRR 
itemsRR 
=RR 
awaitRR 
ApplySortingRR &
(RR& '
tasksRR' ,
,RR, -
queryRR. 3
.RR3 4
SortByRR4 :
,RR: ;
queryRR< A
.RRA B
SortDirectionRRB O
)RRO P
.SS 
SkipSS 
(SS 
(SS 
querySS 
.SS 
PageSS 
-SS 
$numSS  !
)SS! "
*SS# $
querySS% *
.SS* +
PageSizeSS+ 3
)SS3 4
.TT 
TakeTT 
(TT 
queryTT 
.TT 
PageSizeTT  
)TT  !
.UU 
SelectUU 
(UU 
ToDtoUU 
(UU 
)UU 
)UU 
.VV 
ToListAsyncVV 
(VV 
cancellationTokenVV *
)VV* +
;VV+ ,
returnXX 
newXX 
PagedResultXX 
<XX 
TaskDtoXX &
>XX& '
(XX' (
itemsXX( -
,XX- .
queryXX/ 4
.XX4 5
PageXX5 9
,XX9 :
queryXX; @
.XX@ A
PageSizeXXA I
,XXI J

totalCountXXK U
)XXU V
;XXV W
}YY 
public[[ 

async[[ 
Task[[ 
<[[ 

TaskExport[[  
>[[  !
ExportTasksAsync[[" 2
([[2 3
	TaskQuery[[3 <
query[[= B
,[[B C
CancellationToken[[D U
cancellationToken[[V g
=[[h i
default[[j q
)[[q r
{\\ !
ArgumentNullException]] 
.]] 
ThrowIfNull]] )
(]]) *
query]]* /
)]]/ 0
;]]0 1
var`` 
rows`` 
=`` 
await`` 
ApplySorting`` %
(``% &
FilterTasks``& 1
(``1 2
query``2 7
)``7 8
,``8 9
query``: ?
.``? @
SortBy``@ F
,``F G
query``H M
.``M N
SortDirection``N [
)``[ \
.aa 
Takeaa 
(aa 
MaxExportRowsaa 
+aa  !
$numaa" #
)aa# $
.bb 
Selectbb 
(bb 
ToDtobb 
(bb 
)bb 
)bb 
.cc 
ToListAsynccc 
(cc 
cancellationTokencc *
)cc* +
;cc+ ,
varee 
	truncatedee 
=ee 
rowsee 
.ee 
Countee "
>ee# $
MaxExportRowsee% 2
;ee2 3
returnff 
newff 

TaskExportff 
(ff 
	truncatedff '
?ff( )
rowsff* .
.ff. /
GetRangeff/ 7
(ff7 8
$numff8 9
,ff9 :
MaxExportRowsff; H
)ffH I
:ffJ K
rowsffL P
,ffP Q
	truncatedffR [
)ff[ \
;ff\ ]
}gg 
privatejj 

IQueryablejj 
<jj 
TaskItemjj 
>jj  
FilterTasksjj! ,
(jj, -
	TaskQueryjj- 6
queryjj7 <
)jj< =
{kk 
varoo 
dueFromDateoo 
=oo 
queryoo 
.oo  
DueFromoo  '
?oo' (
.oo( )
Dateoo) -
;oo- .
varpp 
	dueToDatepp 
=pp 
querypp 
.pp 
DueTopp #
?pp# $
.pp$ %
Datepp% )
;pp) *
ifqq 

(qq 
dueFromDateqq 
>qq 
	dueToDateqq #
)qq# $
{rr 	
throwss 
newss 
BadRequestExceptionss )
(ss) *
$strss* O
)ssO P
;ssP Q
}tt 	
varvv 
tasksvv 
=vv 
VisibleTasksvv  
(vv  !
)vv! "
;vv" #
ifxx 

(xx 
!xx 
stringxx 
.xx 
IsNullOrWhiteSpacexx &
(xx& '
queryxx' ,
.xx, -
Searchxx- 3
)xx3 4
)xx4 5
{yy 	
varzz 
termzz 
=zz 
queryzz 
.zz 
Searchzz #
.zz# $
Trimzz$ (
(zz( )
)zz) *
;zz* +
tasks{{ 
={{ 
tasks{{ 
.{{ 
Where{{ 
({{  
t{{  !
=>{{" $
t{{% &
.{{& '
Title{{' ,
.{{, -
Contains{{- 5
({{5 6
term{{6 :
){{: ;
||{{< >
({{? @
t{{@ A
.{{A B
Description{{B M
!={{N P
null{{Q U
&&{{V X
t{{Y Z
.{{Z [
Description{{[ f
.{{f g
Contains{{g o
({{o p
term{{p t
){{t u
){{u v
){{v w
;{{w x
}|| 	
if~~ 

(~~ 
query~~ 
.~~ 
Status~~ 
is~~ 
{~~ 
}~~ 
status~~  &
)~~& '
{ 	
tasks
ÄÄ 
=
ÄÄ 
tasks
ÄÄ 
.
ÄÄ 
Where
ÄÄ 
(
ÄÄ  
t
ÄÄ  !
=>
ÄÄ" $
t
ÄÄ% &
.
ÄÄ& '
Status
ÄÄ' -
==
ÄÄ. 0
status
ÄÄ1 7
)
ÄÄ7 8
;
ÄÄ8 9
}
ÅÅ 	
if
ÉÉ 

(
ÉÉ 
query
ÉÉ 
.
ÉÉ 
Priority
ÉÉ 
is
ÉÉ 
{
ÉÉ 
}
ÉÉ  !
priority
ÉÉ" *
)
ÉÉ* +
{
ÑÑ 	
tasks
ÖÖ 
=
ÖÖ 
tasks
ÖÖ 
.
ÖÖ 
Where
ÖÖ 
(
ÖÖ  
t
ÖÖ  !
=>
ÖÖ" $
t
ÖÖ% &
.
ÖÖ& '
Priority
ÖÖ' /
==
ÖÖ0 2
priority
ÖÖ3 ;
)
ÖÖ; <
;
ÖÖ< =
}
ÜÜ 	
if
àà 

(
àà 
query
àà 
.
àà 

CategoryId
àà 
is
àà 
{
àà  !
}
àà" #

categoryId
àà$ .
)
àà. /
{
ââ 	
tasks
ää 
=
ää 
tasks
ää 
.
ää 
Where
ää 
(
ää  
t
ää  !
=>
ää" $
t
ää% &
.
ää& '

CategoryId
ää' 1
==
ää2 4

categoryId
ää5 ?
)
ää? @
;
ää@ A
}
ãã 	
if
çç 

(
çç 
query
çç 
.
çç 
AssignedToUserId
çç "
is
çç# %
{
çç& '
}
çç( )

assigneeId
çç* 4
&&
çç5 7
_currentUser
çç8 D
.
ççD E
IsAdmin
ççE L
)
ççL M
{
éé 	
tasks
èè 
=
èè 
tasks
èè 
.
èè 
Where
èè 
(
èè  
t
èè  !
=>
èè" $
t
èè% &
.
èè& '
AssignedToUserId
èè' 7
==
èè8 :

assigneeId
èè; E
)
èèE F
;
èèF G
}
êê 	
if
íí 

(
íí 
dueFromDate
íí 
is
íí 
{
íí 
}
íí 
dueFrom
íí &
)
íí& '
{
ìì 	
tasks
îî 
=
îî 
tasks
îî 
.
îî 
Where
îî 
(
îî  
t
îî  !
=>
îî" $
t
îî% &
.
îî& '
DueDate
îî' .
>=
îî/ 1
dueFrom
îî2 9
)
îî9 :
;
îî: ;
}
ïï 	
if
óó 

(
óó 
	dueToDate
óó 
is
óó 
{
óó 
}
óó 
dueTo
óó "
)
óó" #
{
òò 	
tasks
ôô 
=
ôô 
tasks
ôô 
.
ôô 
Where
ôô 
(
ôô  
t
ôô  !
=>
ôô" $
t
ôô% &
.
ôô& '
DueDate
ôô' .
<=
ôô/ 1
dueTo
ôô2 7
)
ôô7 8
;
ôô8 9
}
öö 	
if
úú 

(
úú 
query
úú 
.
úú 
Overdue
úú 
==
úú 
true
úú !
)
úú! "
{
ùù 	
var
ûû 
today
ûû 
=
ûû 
TodayUtc
ûû  
;
ûû  !
tasks
üü 
=
üü 
tasks
üü 
.
üü 
Where
üü 
(
üü  
t
üü  !
=>
üü" $
t
üü% &
.
üü& '
DueDate
üü' .
<
üü/ 0
today
üü1 6
&&
üü7 9
t
üü: ;
.
üü; <
Status
üü< B
!=
üüC E
TaskItemStatus
üüF T
.
üüT U
	Completed
üüU ^
)
üü^ _
;
üü_ `
}
†† 	
return
¢¢ 
tasks
¢¢ 
;
¢¢ 
}
££ 
public
•• 

async
•• 
Task
•• 
<
•• 
TaskDto
•• 
>
•• 
GetTaskAsync
•• +
(
••+ ,
int
••, /
taskId
••0 6
,
••6 7
CancellationToken
••8 I
cancellationToken
••J [
=
••\ ]
default
••^ e
)
••e f
{
¶¶ 
return
ßß 
await
ßß 
VisibleTasks
ßß !
(
ßß! "
)
ßß" #
.
®® 
Where
®® 
(
®® 
t
®® 
=>
®® 
t
®® 
.
®® 
Id
®® 
==
®® 
taskId
®®  &
)
®®& '
.
©© 
Select
©© 
(
©© 
ToDto
©© 
(
©© 
)
©© 
)
©© 
.
™™ "
SingleOrDefaultAsync
™™ !
(
™™! "
cancellationToken
™™" 3
)
™™3 4
??
´´ 
throw
´´ 
TaskNotFound
´´ !
(
´´! "
taskId
´´" (
)
´´( )
;
´´) *
}
¨¨ 
public
ÆÆ 

async
ÆÆ 
Task
ÆÆ 
<
ÆÆ 
TaskDto
ÆÆ 
>
ÆÆ 
CreateTaskAsync
ÆÆ .
(
ÆÆ. /
CreateTaskRequest
ÆÆ/ @
request
ÆÆA H
,
ÆÆH I
CancellationToken
ÆÆJ [
cancellationToken
ÆÆ\ m
=
ÆÆn o
default
ÆÆp w
)
ÆÆw x
{
ØØ #
ArgumentNullException
∞∞ 
.
∞∞ 
ThrowIfNull
∞∞ )
(
∞∞) *
request
∞∞* 1
)
∞∞1 2
;
∞∞2 3$
EnsureDueDateNotInPast
≤≤ 
(
≤≤ 
request
≤≤ &
.
≤≤& '
DueDate
≤≤' .
)
≤≤. /
;
≤≤/ 0
await
≥≥ '
EnsureCategoryExistsAsync
≥≥ '
(
≥≥' (
request
≥≥( /
.
≥≥/ 0

CategoryId
≥≥0 :
,
≥≥: ;
cancellationToken
≥≥< M
)
≥≥M N
;
≥≥N O
var
∂∂ 

assigneeId
∂∂ 
=
∂∂ 
request
∂∂  
.
∂∂  !
AssignedToUserId
∂∂! 1
??
∂∂2 4
(
∂∂5 6
_currentUser
∂∂6 B
.
∂∂B C
IsAdmin
∂∂C J
?
∂∂K L
null
∂∂M Q
:
∂∂R S
_currentUser
∂∂T `
.
∂∂` a
UserId
∂∂a g
)
∂∂g h
;
∂∂h i
var
∑∑ 
assigneeName
∑∑ 
=
∑∑ 
await
∑∑  "
EnsureCanAssignAsync
∑∑! 5
(
∑∑5 6

assigneeId
∑∑6 @
,
∑∑@ A
currentAssigneeId
∑∑B S
:
∑∑S T
null
∑∑U Y
,
∑∑Y Z
cancellationToken
∑∑[ l
)
∑∑l m
;
∑∑m n
var
ππ 
task
ππ 
=
ππ 
new
ππ 
TaskItem
ππ 
{
∫∫ 	
Title
ªª 
=
ªª 
request
ªª 
.
ªª 
Title
ªª !
.
ªª! "
Trim
ªª" &
(
ªª& '
)
ªª' (
,
ªª( )
Description
ºº 
=
ºº "
NormalizeDescription
ºº .
(
ºº. /
request
ºº/ 6
.
ºº6 7
Description
ºº7 B
)
ººB C
,
ººC D
Priority
ΩΩ 
=
ΩΩ 
request
ΩΩ 
.
ΩΩ 
Priority
ΩΩ '
,
ΩΩ' (
Status
ææ 
=
ææ 
TaskItemStatus
ææ #
.
ææ# $
Pending
ææ$ +
,
ææ+ ,
DueDate
øø 
=
øø 
request
øø 
.
øø 
DueDate
øø %
?
øø% &
.
øø& '
Date
øø' +
,
øø+ ,

CategoryId
¿¿ 
=
¿¿ 
request
¿¿  
.
¿¿  !

CategoryId
¿¿! +
,
¿¿+ ,
AssignedToUserId
¡¡ 
=
¡¡ 

assigneeId
¡¡ )
,
¡¡) *
CreatedByUserId
¬¬ 
=
¬¬ 
_currentUser
¬¬ *
.
¬¬* +
UserId
¬¬+ 1
,
¬¬1 2
}
√√ 	
;
√√	 

AddActivity
≈≈ 
(
≈≈ 
task
≈≈ 
,
≈≈ 
ActivityAction
≈≈ (
.
≈≈( )
Created
≈≈) 0
,
≈≈0 1
$"
≈≈2 4
$str
≈≈4 O
{
≈≈O P
task
≈≈P T
.
≈≈T U
Priority
≈≈U ]
}
≈≈] ^
"
≈≈^ _
)
≈≈_ `
;
≈≈` a
if
∆∆ 

(
∆∆ 

assigneeId
∆∆ 
is
∆∆ 
not
∆∆ 
null
∆∆ "
)
∆∆" #
{
«« 	
AddActivity
»» 
(
»» 
task
»» 
,
»» 
ActivityAction
»» ,
.
»», -
Assigned
»»- 5
,
»»5 6
$"
»»7 9
$str
»»9 E
{
»»E F
assigneeName
»»F R
}
»»R S
"
»»S T
)
»»T U
;
»»U V
}
…… 	
_db
ÀÀ 
.
ÀÀ 
Tasks
ÀÀ 
.
ÀÀ 
Add
ÀÀ 
(
ÀÀ 
task
ÀÀ 
)
ÀÀ 
;
ÀÀ 
await
ÃÃ 
_db
ÃÃ 
.
ÃÃ 
SaveChangesAsync
ÃÃ "
(
ÃÃ" #
cancellationToken
ÃÃ# 4
)
ÃÃ4 5
;
ÃÃ5 6
_logger
ŒŒ 
.
ŒŒ 
TaskCreated
ŒŒ 
(
ŒŒ 
task
ŒŒ  
.
ŒŒ  !
Id
ŒŒ! #
,
ŒŒ# $
_currentUser
ŒŒ% 1
.
ŒŒ1 2
UserId
ŒŒ2 8
)
ŒŒ8 9
;
ŒŒ9 :
await
œœ 
	_notifier
œœ 
.
œœ 
TaskChangedAsync
œœ (
(
œœ( )
task
œœ) -
.
œœ- .
Id
œœ. 0
,
œœ0 1
TaskChangeKind
œœ2 @
.
œœ@ A
Created
œœA H
,
œœH I
[
œœJ K
task
œœK O
.
œœO P
CreatedByUserId
œœP _
,
œœ_ `
task
œœa e
.
œœe f
AssignedToUserId
œœf v
]
œœv w
)
œœw x
;
œœx y
return
–– 
await
–– 
GetTaskAsync
–– !
(
––! "
task
––" &
.
––& '
Id
––' )
,
––) *
cancellationToken
––+ <
)
––< =
;
––= >
}
—— 
public
”” 

async
”” 
Task
”” 
<
”” 
TaskDto
”” 
>
”” 
UpdateTaskAsync
”” .
(
””. /
int
””/ 2
taskId
””3 9
,
””9 :
UpdateTaskRequest
””; L
request
””M T
,
””T U
CancellationToken
””V g
cancellationToken
””h y
=
””z {
default””| É
)””É Ñ
{
‘‘ #
ArgumentNullException
’’ 
.
’’ 
ThrowIfNull
’’ )
(
’’) *
request
’’* 1
)
’’1 2
;
’’2 3
var
◊◊ 
task
◊◊ 
=
◊◊ 
await
◊◊ "
FindVisibleTaskAsync
◊◊ -
(
◊◊- .
taskId
◊◊. 4
,
◊◊4 5
cancellationToken
◊◊6 G
)
◊◊G H
;
◊◊H I
if
ÿÿ 

(
ÿÿ 
!
ÿÿ 
CanEdit
ÿÿ 
(
ÿÿ 
task
ÿÿ 
)
ÿÿ 
)
ÿÿ 
{
ŸŸ 	
throw
⁄⁄ 
new
⁄⁄  
ForbiddenException
⁄⁄ (
(
⁄⁄( )
$str
⁄⁄) b
)
⁄⁄b c
;
⁄⁄c d
}
€€ 	
if
›› 

(
›› 
request
›› 
.
›› 
DueDate
›› 
?
›› 
.
›› 
Date
›› !
!=
››" $
task
››% )
.
››) *
DueDate
››* 1
)
››1 2
{
ﬁﬁ 	$
EnsureDueDateNotInPast
ﬂﬂ "
(
ﬂﬂ" #
request
ﬂﬂ# *
.
ﬂﬂ* +
DueDate
ﬂﬂ+ 2
)
ﬂﬂ2 3
;
ﬂﬂ3 4
}
‡‡ 	
var
‚‚ 
categoryChange
‚‚ 
=
‚‚ 
string
‚‚ #
.
‚‚# $
Empty
‚‚$ )
;
‚‚) *
if
„„ 

(
„„ 
request
„„ 
.
„„ 

CategoryId
„„ 
!=
„„ !
task
„„" &
.
„„& '

CategoryId
„„' 1
)
„„1 2
{
‰‰ 	
await
ÂÂ '
EnsureCategoryExistsAsync
ÂÂ +
(
ÂÂ+ ,
request
ÂÂ, 3
.
ÂÂ3 4

CategoryId
ÂÂ4 >
,
ÂÂ> ?
cancellationToken
ÂÂ@ Q
)
ÂÂQ R
;
ÂÂR S
categoryChange
ÊÊ 
=
ÊÊ 
$"
ÁÁ 
$str
ÁÁ 
{
ÁÁ 
await
ÁÁ "
CategoryNameAsync
ÁÁ# 4
(
ÁÁ4 5
task
ÁÁ5 9
.
ÁÁ9 :

CategoryId
ÁÁ: D
,
ÁÁD E
cancellationToken
ÁÁF W
)
ÁÁW X
}
ÁÁX Y
$str
ÁÁY \
{
ÁÁ\ ]
await
ÁÁ] b
CategoryNameAsync
ÁÁc t
(
ÁÁt u
request
ÁÁu |
.
ÁÁ| }

CategoryIdÁÁ} á
,ÁÁá à!
cancellationTokenÁÁâ ö
)ÁÁö õ
}ÁÁõ ú
"ÁÁú ù
;ÁÁù û
}
ËË 	
var
ÎÎ  
previousAssigneeId
ÎÎ 
=
ÎÎ  
task
ÎÎ! %
.
ÎÎ% &
AssignedToUserId
ÎÎ& 6
;
ÎÎ6 7
string
ÏÏ 
?
ÏÏ 
assigneeName
ÏÏ 
=
ÏÏ 
null
ÏÏ #
;
ÏÏ# $
if
ÌÌ 

(
ÌÌ 
request
ÌÌ 
.
ÌÌ 
AssignedToUserId
ÌÌ $
!=
ÌÌ% '
task
ÌÌ( ,
.
ÌÌ, -
AssignedToUserId
ÌÌ- =
)
ÌÌ= >
{
ÓÓ 	
assigneeName
ÔÔ 
=
ÔÔ 
await
ÔÔ  "
EnsureCanAssignAsync
ÔÔ! 5
(
ÔÔ5 6
request
ÔÔ6 =
.
ÔÔ= >
AssignedToUserId
ÔÔ> N
,
ÔÔN O
task
ÔÔP T
.
ÔÔT U
AssignedToUserId
ÔÔU e
,
ÔÔe f
cancellationToken
ÔÔg x
)
ÔÔx y
;
ÔÔy z
}
 	
var
ÚÚ 
changes
ÚÚ 
=
ÚÚ 
new
ÚÚ 
List
ÚÚ 
<
ÚÚ 
string
ÚÚ %
>
ÚÚ% &
(
ÚÚ& '
)
ÚÚ' (
;
ÚÚ( )
Track
ÛÛ 
(
ÛÛ 
changes
ÛÛ 
,
ÛÛ 
$str
ÛÛ 
,
ÛÛ 
task
ÛÛ  $
.
ÛÛ$ %
Title
ÛÛ% *
,
ÛÛ* +
request
ÛÛ, 3
.
ÛÛ3 4
Title
ÛÛ4 9
.
ÛÛ9 :
Trim
ÛÛ: >
(
ÛÛ> ?
)
ÛÛ? @
,
ÛÛ@ A
v
ÛÛB C
=>
ÛÛD F
task
ÛÛG K
.
ÛÛK L
Title
ÛÛL Q
=
ÛÛR S
v
ÛÛT U
)
ÛÛU V
;
ÛÛV W
Track
ÙÙ 
(
ÙÙ 
changes
ÙÙ 
,
ÙÙ 
$str
ÙÙ $
,
ÙÙ$ %
task
ÙÙ& *
.
ÙÙ* +
Description
ÙÙ+ 6
,
ÙÙ6 7"
NormalizeDescription
ÙÙ8 L
(
ÙÙL M
request
ÙÙM T
.
ÙÙT U
Description
ÙÙU `
)
ÙÙ` a
,
ÙÙa b
v
ÙÙc d
=>
ÙÙe g
task
ÙÙh l
.
ÙÙl m
Description
ÙÙm x
=
ÙÙy z
v
ÙÙ{ |
,
ÙÙ| }

showValuesÙÙ~ à
:ÙÙà â
falseÙÙä è
)ÙÙè ê
;ÙÙê ë
Track
ıı 
(
ıı 
changes
ıı 
,
ıı 
$str
ıı !
,
ıı! "
task
ıı# '
.
ıı' (
Priority
ıı( 0
,
ıı0 1
request
ıı2 9
.
ıı9 :
Priority
ıı: B
,
ııB C
v
ııD E
=>
ııF H
task
ııI M
.
ııM N
Priority
ııN V
=
ııW X
v
ııY Z
)
ııZ [
;
ıı[ \
Track
ˆˆ 
(
ˆˆ 
changes
ˆˆ 
,
ˆˆ 
$str
ˆˆ !
,
ˆˆ! "
task
ˆˆ# '
.
ˆˆ' (
DueDate
ˆˆ( /
,
ˆˆ/ 0
request
ˆˆ1 8
.
ˆˆ8 9
DueDate
ˆˆ9 @
?
ˆˆ@ A
.
ˆˆA B
Date
ˆˆB F
,
ˆˆF G
v
ˆˆH I
=>
ˆˆJ L
task
ˆˆM Q
.
ˆˆQ R
DueDate
ˆˆR Y
=
ˆˆZ [
v
ˆˆ\ ]
,
ˆˆ] ^
format
ˆˆ_ e
:
ˆˆe f
Display
ˆˆg n
.
ˆˆn o
Date
ˆˆo s
)
ˆˆs t
;
ˆˆt u
if
˜˜ 

(
˜˜ 
categoryChange
˜˜ 
.
˜˜ 
Length
˜˜ !
>
˜˜" #
$num
˜˜$ %
)
˜˜% &
{
¯¯ 	
changes
˘˘ 
.
˘˘ 
Add
˘˘ 
(
˘˘ 
categoryChange
˘˘ &
)
˘˘& '
;
˘˘' (
task
˙˙ 
.
˙˙ 

CategoryId
˙˙ 
=
˙˙ 
request
˙˙ %
.
˙˙% &

CategoryId
˙˙& 0
;
˙˙0 1
}
˚˚ 	
if
˝˝ 

(
˝˝ 
changes
˝˝ 
.
˝˝ 
Count
˝˝ 
>
˝˝ 
$num
˝˝ 
)
˝˝ 
{
˛˛ 	
AddActivity
ˇˇ 
(
ˇˇ 
task
ˇˇ 
,
ˇˇ 
ActivityAction
ˇˇ ,
.
ˇˇ, -
Updated
ˇˇ- 4
,
ˇˇ4 5
string
ˇˇ6 <
.
ˇˇ< =
Join
ˇˇ= A
(
ˇˇA B
$str
ˇˇB F
,
ˇˇF G
changes
ˇˇH O
)
ˇˇO P
)
ˇˇP Q
;
ˇˇQ R
}
ÄÄ 	
if
ÇÇ 

(
ÇÇ 
request
ÇÇ 
.
ÇÇ 
AssignedToUserId
ÇÇ $
!=
ÇÇ% '
task
ÇÇ( ,
.
ÇÇ, -
AssignedToUserId
ÇÇ- =
)
ÇÇ= >
{
ÉÉ 	
AddActivity
ÑÑ 
(
ÑÑ 
task
ÑÑ 
,
ÑÑ 
ActivityAction
ÑÑ ,
.
ÑÑ, -
Assigned
ÑÑ- 5
,
ÑÑ5 6
assigneeName
ÑÑ7 C
is
ÑÑD F
null
ÑÑG K
?
ÑÑL M
$str
ÑÑN Z
:
ÑÑ[ \
$"
ÑÑ] _
$str
ÑÑ_ k
{
ÑÑk l
assigneeName
ÑÑl x
}
ÑÑx y
"
ÑÑy z
)
ÑÑz {
;
ÑÑ{ |
task
ÖÖ 
.
ÖÖ 
AssignedToUserId
ÖÖ !
=
ÖÖ" #
request
ÖÖ$ +
.
ÖÖ+ ,
AssignedToUserId
ÖÖ, <
;
ÖÖ< =
}
ÜÜ 	
var
àà 
	oldStatus
àà 
=
àà 
ApplyStatus
àà #
(
àà# $
task
àà$ (
,
àà( )
request
àà* 1
.
àà1 2
Status
àà2 8
)
àà8 9
;
àà9 :
await
ää "
SaveTaskChangesAsync
ää "
(
ää" #
cancellationToken
ää# 4
)
ää4 5
;
ää5 6
_logger
ãã 
.
ãã 
TaskUpdated
ãã 
(
ãã 
task
ãã  
.
ãã  !
Id
ãã! #
,
ãã# $
_currentUser
ãã% 1
.
ãã1 2
UserId
ãã2 8
)
ãã8 9
;
ãã9 :
LogStatusChange
åå 
(
åå 
task
åå 
,
åå 
	oldStatus
åå '
)
åå' (
;
åå( )
await
çç 
	_notifier
çç 
.
çç 
TaskChangedAsync
çç (
(
çç( )
task
éé 
.
éé 
Id
éé 
,
éé 
TaskChangeKind
éé #
.
éé# $
Updated
éé$ +
,
éé+ ,
[
éé- .
task
éé. 2
.
éé2 3
CreatedByUserId
éé3 B
,
ééB C 
previousAssigneeId
ééD V
,
ééV W
task
ééX \
.
éé\ ]
AssignedToUserId
éé] m
]
éém n
)
één o
;
ééo p
return
êê 
await
êê 
GetTaskAsync
êê !
(
êê! "
task
êê" &
.
êê& '
Id
êê' )
,
êê) *
cancellationToken
êê+ <
)
êê< =
;
êê= >
}
ëë 
public
ìì 

async
ìì 
Task
ìì 
<
ìì 
TaskDto
ìì 
>
ìì 
UpdateStatusAsync
ìì 0
(
ìì0 1
int
ìì1 4
taskId
ìì5 ;
,
ìì; <%
UpdateTaskStatusRequest
ìì= T
request
ììU \
,
ìì\ ]
CancellationToken
ìì^ o 
cancellationTokenììp Å
=ììÇ É
defaultììÑ ã
)ììã å
{
îî #
ArgumentNullException
ïï 
.
ïï 
ThrowIfNull
ïï )
(
ïï) *
request
ïï* 1
)
ïï1 2
;
ïï2 3
var
ññ 
	newStatus
ññ 
=
ññ 
request
ññ 
.
ññ  
Status
ññ  &
??
ññ' )
throw
ññ* /
new
ññ0 3!
BadRequestException
ññ4 G
(
ññG H
$str
ññH ]
)
ññ] ^
;
ññ^ _
var
òò 
task
òò 
=
òò 
await
òò "
FindVisibleTaskAsync
òò -
(
òò- .
taskId
òò. 4
,
òò4 5
cancellationToken
òò6 G
)
òòG H
;
òòH I
if
ôô 

(
ôô 
!
ôô 
CanChangeStatus
ôô 
(
ôô 
task
ôô !
)
ôô! "
)
ôô" #
{
öö 	
throw
õõ 
new
õõ  
ForbiddenException
õõ (
(
õõ( )
$str
õõ) l
)
õõl m
;
õõm n
}
úú 	
var
ûû 
	oldStatus
ûû 
=
ûû 
ApplyStatus
ûû #
(
ûû# $
task
ûû$ (
,
ûû( )
	newStatus
ûû* 3
)
ûû3 4
;
ûû4 5
await
üü "
SaveTaskChangesAsync
üü "
(
üü" #
cancellationToken
üü# 4
)
üü4 5
;
üü5 6
LogStatusChange
†† 
(
†† 
task
†† 
,
†† 
	oldStatus
†† '
)
††' (
;
††( )
await
°°  
NotifyUpdatedAsync
°°  
(
°°  !
task
°°! %
)
°°% &
;
°°& '
return
££ 
await
££ 
GetTaskAsync
££ !
(
££! "
task
££" &
.
££& '
Id
££' )
,
££) *
cancellationToken
££+ <
)
££< =
;
££= >
}
§§ 
public
¶¶ 

async
¶¶ 
Task
¶¶ 
DeleteTaskAsync
¶¶ %
(
¶¶% &
int
¶¶& )
taskId
¶¶* 0
,
¶¶0 1
CancellationToken
¶¶2 C
cancellationToken
¶¶D U
=
¶¶V W
default
¶¶X _
)
¶¶_ `
{
ßß 
var
®® 
task
®® 
=
®® 
await
®® "
FindVisibleTaskAsync
®® -
(
®®- .
taskId
®®. 4
,
®®4 5
cancellationToken
®®6 G
)
®®G H
;
®®H I
if
©© 

(
©© 
!
©© 
	CanDelete
©© 
(
©© 
task
©© 
)
©© 
)
©© 
{
™™ 	
throw
´´ 
new
´´  
ForbiddenException
´´ (
(
´´( )
$str
´´) d
)
´´d e
;
´´e f
}
¨¨ 	
AddActivity
ÆÆ 
(
ÆÆ 
task
ÆÆ 
,
ÆÆ 
ActivityAction
ÆÆ (
.
ÆÆ( )
Deleted
ÆÆ) 0
,
ÆÆ0 1
$str
ÆÆ2 @
)
ÆÆ@ A
;
ÆÆA B
_db
ØØ 
.
ØØ 
Tasks
ØØ 
.
ØØ 
Remove
ØØ 
(
ØØ 
task
ØØ 
)
ØØ 
;
ØØ 
await
∞∞ "
SaveTaskChangesAsync
∞∞ "
(
∞∞" #
cancellationToken
∞∞# 4
)
∞∞4 5
;
∞∞5 6
_logger
≤≤ 
.
≤≤ 
TaskDeleted
≤≤ 
(
≤≤ 
task
≤≤  
.
≤≤  !
Id
≤≤! #
,
≤≤# $
_currentUser
≤≤% 1
.
≤≤1 2
UserId
≤≤2 8
)
≤≤8 9
;
≤≤9 :
await
≥≥ 
	_notifier
≥≥ 
.
≥≥ 
TaskChangedAsync
≥≥ (
(
≥≥( )
task
≥≥) -
.
≥≥- .
Id
≥≥. 0
,
≥≥0 1
TaskChangeKind
≥≥2 @
.
≥≥@ A
Deleted
≥≥A H
,
≥≥H I
[
≥≥J K
task
≥≥K O
.
≥≥O P
CreatedByUserId
≥≥P _
,
≥≥_ `
task
≥≥a e
.
≥≥e f
AssignedToUserId
≥≥f v
]
≥≥v w
)
≥≥w x
;
≥≥x y
}
¥¥ 
private
∂∂ 
Task
∂∂  
NotifyUpdatedAsync
∂∂ #
(
∂∂# $
TaskItem
∂∂$ ,
task
∂∂- 1
)
∂∂1 2
=>
∂∂3 5
	_notifier
∑∑ 
.
∑∑ 
TaskChangedAsync
∑∑ "
(
∑∑" #
task
∑∑# '
.
∑∑' (
Id
∑∑( *
,
∑∑* +
TaskChangeKind
∑∑, :
.
∑∑: ;
Updated
∑∑; B
,
∑∑B C
[
∑∑D E
task
∑∑E I
.
∑∑I J
CreatedByUserId
∑∑J Y
,
∑∑Y Z
task
∑∑[ _
.
∑∑_ `
AssignedToUserId
∑∑` p
]
∑∑p q
)
∑∑q r
;
∑∑r s
public
ππ 

async
ππ 
Task
ππ 
<
ππ 
IReadOnlyList
ππ #
<
ππ# $
ActivityDto
ππ$ /
>
ππ/ 0
>
ππ0 1
GetActivityAsync
ππ2 B
(
ππB C
int
ππC F
taskId
ππG M
,
ππM N
CancellationToken
ππO `
cancellationToken
ππa r
=
ππs t
default
ππu |
)
ππ| }
{
∫∫ 
if
ªª 

(
ªª 
!
ªª 
await
ªª 
VisibleTasks
ªª 
(
ªª  
)
ªª  !
.
ªª! "
AnyAsync
ªª" *
(
ªª* +
t
ªª+ ,
=>
ªª- /
t
ªª0 1
.
ªª1 2
Id
ªª2 4
==
ªª5 7
taskId
ªª8 >
,
ªª> ?
cancellationToken
ªª@ Q
)
ªªQ R
)
ªªR S
{
ºº 	
throw
ΩΩ 
TaskNotFound
ΩΩ 
(
ΩΩ 
taskId
ΩΩ %
)
ΩΩ% &
;
ΩΩ& '
}
ææ 	
var
¬¬ 
visibleTasks
¬¬ 
=
¬¬ 
VisibleTasks
¬¬ '
(
¬¬' (
)
¬¬( )
;
¬¬) *
return
√√ 
await
√√ 
_db
√√ 
.
√√ 
ActivityLogs
√√ %
.
ƒƒ 
AsNoTracking
ƒƒ 
(
ƒƒ 
)
ƒƒ 
.
≈≈ 
Where
≈≈ 
(
≈≈ 
a
≈≈ 
=>
≈≈ 
a
≈≈ 
.
≈≈ 

TaskItemId
≈≈ $
==
≈≈% '
taskId
≈≈( .
&&
≈≈/ 1
visibleTasks
≈≈2 >
.
≈≈> ?
Any
≈≈? B
(
≈≈B C
t
≈≈C D
=>
≈≈E G
t
≈≈H I
.
≈≈I J
Id
≈≈J L
==
≈≈M O
a
≈≈P Q
.
≈≈Q R

TaskItemId
≈≈R \
)
≈≈\ ]
)
≈≈] ^
.
∆∆ 
OrderByDescending
∆∆ 
(
∆∆ 
a
∆∆  
=>
∆∆! #
a
∆∆$ %
.
∆∆% &
	CreatedAt
∆∆& /
)
∆∆/ 0
.
«« 
ThenByDescending
«« 
(
«« 
a
«« 
=>
««  "
a
««# $
.
««$ %
Id
««% '
)
««' (
.
»» 
Select
»» 
(
»» 
a
»» 
=>
»» 
new
»» 
ActivityDto
»» (
(
»»( )
a
…… 
.
…… 
Id
…… 
,
…… 
a
   
.
   
Action
   
.
   
ToString
   !
(
  ! "
)
  " #
,
  # $
a
ÀÀ 
.
ÀÀ 
Details
ÀÀ 
,
ÀÀ 
a
ÃÃ 
.
ÃÃ 
User
ÃÃ 
==
ÃÃ 
null
ÃÃ 
?
ÃÃ  
null
ÃÃ! %
:
ÃÃ& '
new
ÃÃ( +
UserSummaryDto
ÃÃ, :
(
ÃÃ: ;
a
ÃÃ; <
.
ÃÃ< =
User
ÃÃ= A
.
ÃÃA B
Id
ÃÃB D
,
ÃÃD E
a
ÃÃF G
.
ÃÃG H
User
ÃÃH L
.
ÃÃL M
FullName
ÃÃM U
,
ÃÃU V
a
ÃÃW X
.
ÃÃX Y
User
ÃÃY ]
.
ÃÃ] ^
Email
ÃÃ^ c
)
ÃÃc d
,
ÃÃd e
a
ÕÕ 
.
ÕÕ 
	CreatedAt
ÕÕ 
)
ÕÕ 
)
ÕÕ 
.
ŒŒ 
ToListAsync
ŒŒ 
(
ŒŒ 
cancellationToken
ŒŒ *
)
ŒŒ* +
;
ŒŒ+ ,
}
œœ 
private
’’ 
async
’’ 
Task
’’ "
SaveTaskChangesAsync
’’ +
(
’’+ ,
CancellationToken
’’, =
cancellationToken
’’> O
)
’’O P
{
÷÷ 
try
◊◊ 
{
ÿÿ 	
await
ŸŸ 
_db
ŸŸ 
.
ŸŸ 
SaveChangesAsync
ŸŸ &
(
ŸŸ& '
cancellationToken
ŸŸ' 8
)
ŸŸ8 9
;
ŸŸ9 :
}
⁄⁄ 	
catch
€€ 
(
€€ *
DbUpdateConcurrencyException
€€ +
)
€€+ ,
{
‹‹ 	
throw
›› 
new
›› 
ConflictException
›› '
(
››' (
$str
››( i
)
››i j
;
››j k
}
ﬁﬁ 	
}
ﬂﬂ 
private
‰‰ 

IQueryable
‰‰ 
<
‰‰ 
TaskItem
‰‰ 
>
‰‰  
VisibleTasks
‰‰! -
(
‰‰- .
)
‰‰. /
{
ÂÂ 
var
ÊÊ 
tasks
ÊÊ 
=
ÊÊ 
_db
ÊÊ 
.
ÊÊ 
Tasks
ÊÊ 
.
ÊÊ 
AsNoTracking
ÊÊ *
(
ÊÊ* +
)
ÊÊ+ ,
;
ÊÊ, -
if
ÁÁ 

(
ÁÁ 
_currentUser
ÁÁ 
.
ÁÁ 
IsAdmin
ÁÁ  
)
ÁÁ  !
{
ËË 	
return
ÈÈ 
tasks
ÈÈ 
;
ÈÈ 
}
ÍÍ 	
var
ÏÏ 
userId
ÏÏ 
=
ÏÏ 
_currentUser
ÏÏ !
.
ÏÏ! "
UserId
ÏÏ" (
;
ÏÏ( )
return
ÌÌ 
tasks
ÌÌ 
.
ÌÌ 
Where
ÌÌ 
(
ÌÌ 
t
ÌÌ 
=>
ÌÌ 
t
ÌÌ  !
.
ÌÌ! "
CreatedByUserId
ÌÌ" 1
==
ÌÌ2 4
userId
ÌÌ5 ;
||
ÌÌ< >
t
ÌÌ? @
.
ÌÌ@ A
AssignedToUserId
ÌÌA Q
==
ÌÌR T
userId
ÌÌU [
)
ÌÌ[ \
;
ÌÌ\ ]
}
ÓÓ 
private
 
async
 
Task
 
<
 
TaskItem
 
>
  "
FindVisibleTaskAsync
! 5
(
5 6
int
6 9
taskId
: @
,
@ A
CancellationToken
B S
cancellationToken
T e
)
e f
{
ÒÒ 
var
ÚÚ 
userId
ÚÚ 
=
ÚÚ 
_currentUser
ÚÚ !
.
ÚÚ! "
UserId
ÚÚ" (
;
ÚÚ( )
var
ÛÛ 
isAdmin
ÛÛ 
=
ÛÛ 
_currentUser
ÛÛ "
.
ÛÛ" #
IsAdmin
ÛÛ# *
;
ÛÛ* +
return
ıı 
await
ıı 
_db
ıı 
.
ıı 
Tasks
ıı 
.
ˆˆ 
Where
ˆˆ 
(
ˆˆ 
t
ˆˆ 
=>
ˆˆ 
t
ˆˆ 
.
ˆˆ 
Id
ˆˆ 
==
ˆˆ 
taskId
ˆˆ  &
&&
ˆˆ' )
(
ˆˆ* +
isAdmin
ˆˆ+ 2
||
ˆˆ3 5
t
ˆˆ6 7
.
ˆˆ7 8
CreatedByUserId
ˆˆ8 G
==
ˆˆH J
userId
ˆˆK Q
||
ˆˆR T
t
ˆˆU V
.
ˆˆV W
AssignedToUserId
ˆˆW g
==
ˆˆh j
userId
ˆˆk q
)
ˆˆq r
)
ˆˆr s
.
˜˜ "
SingleOrDefaultAsync
˜˜ !
(
˜˜! "
cancellationToken
˜˜" 3
)
˜˜3 4
??
¯¯ 
throw
¯¯ 
TaskNotFound
¯¯ !
(
¯¯! "
taskId
¯¯" (
)
¯¯( )
;
¯¯) *
}
˘˘ 
private
˚˚ 
bool
˚˚ 
CanEdit
˚˚ 
(
˚˚ 
TaskItem
˚˚ !
task
˚˚" &
)
˚˚& '
=>
˚˚( *
_currentUser
˚˚+ 7
.
˚˚7 8
IsAdmin
˚˚8 ?
||
˚˚@ B
task
˚˚C G
.
˚˚G H
CreatedByUserId
˚˚H W
==
˚˚X Z
_currentUser
˚˚[ g
.
˚˚g h
UserId
˚˚h n
;
˚˚n o
private
˝˝ 
bool
˝˝ 
	CanDelete
˝˝ 
(
˝˝ 
TaskItem
˝˝ #
task
˝˝$ (
)
˝˝( )
=>
˝˝* ,
CanEdit
˝˝- 4
(
˝˝4 5
task
˝˝5 9
)
˝˝9 :
;
˝˝: ;
private
ˇˇ 
bool
ˇˇ 
CanChangeStatus
ˇˇ  
(
ˇˇ  !
TaskItem
ˇˇ! )
task
ˇˇ* .
)
ˇˇ. /
=>
ˇˇ0 2
CanEdit
ˇˇ3 :
(
ˇˇ: ;
task
ˇˇ; ?
)
ˇˇ? @
||
ˇˇA C
task
ˇˇD H
.
ˇˇH I
AssignedToUserId
ˇˇI Y
==
ˇˇZ \
_currentUser
ˇˇ] i
.
ˇˇi j
UserId
ˇˇj p
;
ˇˇp q
private
ÖÖ 
async
ÖÖ 
Task
ÖÖ 
<
ÖÖ 
string
ÖÖ 
?
ÖÖ 
>
ÖÖ "
EnsureCanAssignAsync
ÖÖ  4
(
ÖÖ4 5
int
ÖÖ5 8
?
ÖÖ8 9

assigneeId
ÖÖ: D
,
ÖÖD E
int
ÖÖF I
?
ÖÖI J
currentAssigneeId
ÖÖK \
,
ÖÖ\ ]
CancellationToken
ÖÖ^ o 
cancellationTokenÖÖp Å
)ÖÖÅ Ç
{
ÜÜ 
if
áá 

(
áá 

assigneeId
áá 
is
áá 
null
áá 
)
áá 
{
àà 	
return
ââ 
null
ââ 
;
ââ 
}
ää 	
if
åå 

(
åå 
!
åå 
_currentUser
åå 
.
åå 
IsAdmin
åå !
&&
åå" $

assigneeId
åå% /
!=
åå0 2
_currentUser
åå3 ?
.
åå? @
UserId
åå@ F
&&
ååG I

assigneeId
ååJ T
!=
ååU W
currentAssigneeId
ååX i
)
ååi j
{
çç 	
throw
éé 
new
éé  
ForbiddenException
éé (
(
éé( )
$str
éé) Y
)
ééY Z
;
ééZ [
}
èè 	
return
ëë 
await
ëë 
_db
ëë 
.
ëë 
Users
ëë 
.
íí 
Where
íí 
(
íí 
u
íí 
=>
íí 
u
íí 
.
íí 
Id
íí 
==
íí 

assigneeId
íí  *
)
íí* +
.
ìì 
Select
ìì 
(
ìì 
u
ìì 
=>
ìì 
u
ìì 
.
ìì 
FullName
ìì #
)
ìì# $
.
îî "
SingleOrDefaultAsync
îî !
(
îî! "
cancellationToken
îî" 3
)
îî3 4
??
ïï 
throw
ïï 
new
ïï !
BadRequestException
ïï ,
(
ïï, -
$"
ïï- /
$str
ïï/ 4
{
ïï4 5

assigneeId
ïï5 ?
}
ïï? @
$str
ïï@ P
"
ïïP Q
)
ïïQ R
;
ïïR S
}
ññ 
private
úú 
async
úú 
Task
úú 
<
úú 
string
úú 
>
úú 
CategoryNameAsync
úú 0
(
úú0 1
int
úú1 4
?
úú4 5

categoryId
úú6 @
,
úú@ A
CancellationToken
úúB S
cancellationToken
úúT e
)
úúe f
{
ùù 
if
ûû 

(
ûû 

categoryId
ûû 
is
ûû 
null
ûû 
)
ûû 
{
üü 	
return
†† 
$str
†† 
;
†† 
}
°° 	
return
££ 
await
££ 
_db
££ 
.
££ 

Categories
££ #
.
§§  
IgnoreQueryFilters
§§ 
(
§§  
)
§§  !
.
•• 
Where
•• 
(
•• 
c
•• 
=>
•• 
c
•• 
.
•• 
Id
•• 
==
•• 

categoryId
••  *
)
••* +
.
¶¶ 
Select
¶¶ 
(
¶¶ 
c
¶¶ 
=>
¶¶ 
c
¶¶ 
.
¶¶ 
Name
¶¶ 
)
¶¶  
.
ßß "
SingleOrDefaultAsync
ßß !
(
ßß! "
cancellationToken
ßß" 3
)
ßß3 4
??
®® 
$str
®® 
;
®® 
}
©© 
private
ÆÆ 
TaskItemStatus
ÆÆ 
?
ÆÆ 
ApplyStatus
ÆÆ '
(
ÆÆ' (
TaskItem
ÆÆ( 0
task
ÆÆ1 5
,
ÆÆ5 6
TaskItemStatus
ÆÆ7 E
	newStatus
ÆÆF O
)
ÆÆO P
{
ØØ 
if
∞∞ 

(
∞∞ 
task
∞∞ 
.
∞∞ 
Status
∞∞ 
==
∞∞ 
	newStatus
∞∞ $
)
∞∞$ %
{
±± 	
return
≤≤ 
null
≤≤ 
;
≤≤ 
}
≥≥ 	
var
µµ 
	oldStatus
µµ 
=
µµ 
task
µµ 
.
µµ 
Status
µµ #
;
µµ# $
AddActivity
∂∂ 
(
∂∂ 
task
∂∂ 
,
∂∂ 
ActivityAction
∂∂ (
.
∂∂( )
StatusChanged
∂∂) 6
,
∂∂6 7
$"
∂∂8 :
$str
∂∂: B
{
∂∂B C
Display
∂∂C J
.
∂∂J K
Status
∂∂K Q
(
∂∂Q R
	oldStatus
∂∂R [
)
∂∂[ \
}
∂∂\ ]
$str
∂∂] `
{
∂∂` a
Display
∂∂a h
.
∂∂h i
Status
∂∂i o
(
∂∂o p
	newStatus
∂∂p y
)
∂∂y z
}
∂∂z {
"
∂∂{ |
)
∂∂| }
;
∂∂} ~
task
∏∏ 
.
∏∏ 
Status
∏∏ 
=
∏∏ 
	newStatus
∏∏ 
;
∏∏  
task
ππ 
.
ππ 
CompletedAt
ππ 
=
ππ 
	newStatus
ππ $
==
ππ% '
TaskItemStatus
ππ( 6
.
ππ6 7
	Completed
ππ7 @
?
ππA B
UtcNow
ππC I
:
ππJ K
null
ππL P
;
ππP Q
return
∫∫ 
	oldStatus
∫∫ 
;
∫∫ 
}
ªª 
private
ææ 
void
ææ 
LogStatusChange
ææ  
(
ææ  !
TaskItem
ææ! )
task
ææ* .
,
ææ. /
TaskItemStatus
ææ0 >
?
ææ> ?
	oldStatus
ææ@ I
)
ææI J
{
øø 
if
¿¿ 

(
¿¿ 
	oldStatus
¿¿ 
is
¿¿ 
{
¿¿ 
}
¿¿ 
from
¿¿ !
)
¿¿! "
{
¡¡ 	
_logger
¬¬ 
.
¬¬ 
TaskStatusChanged
¬¬ %
(
¬¬% &
task
¬¬& *
.
¬¬* +
Id
¬¬+ -
,
¬¬- .
from
¬¬/ 3
,
¬¬3 4
task
¬¬5 9
.
¬¬9 :
Status
¬¬: @
,
¬¬@ A
_currentUser
¬¬B N
.
¬¬N O
UserId
¬¬O U
)
¬¬U V
;
¬¬V W
}
√√ 	
}
ƒƒ 
private
∆∆ 
void
∆∆ 
AddActivity
∆∆ 
(
∆∆ 
TaskItem
∆∆ %
task
∆∆& *
,
∆∆* +
ActivityAction
∆∆, :
action
∆∆; A
,
∆∆A B
string
∆∆C I
details
∆∆J Q
)
∆∆Q R
{
«« 
task
»» 
.
»» 

Activities
»» 
.
»» 
Add
»» 
(
»» 
new
»» 
ActivityLog
»»  +
{
…… 	
Action
   
=
   
action
   
,
   
Details
ÀÀ 
=
ÀÀ 
details
ÀÀ 
.
ÀÀ 
Length
ÀÀ $
>
ÀÀ% &
$num
ÀÀ' +
?
ÀÀ, -
details
ÀÀ. 5
[
ÀÀ5 6
..
ÀÀ6 8
$num
ÀÀ8 <
]
ÀÀ< =
:
ÀÀ> ?
details
ÀÀ@ G
,
ÀÀG H
UserId
ÃÃ 
=
ÃÃ 
_currentUser
ÃÃ !
.
ÃÃ! "
UserId
ÃÃ" (
,
ÃÃ( )
	CreatedAt
ÕÕ 
=
ÕÕ 
UtcNow
ÕÕ 
,
ÕÕ 
}
ŒŒ 	
)
ŒŒ	 

;
ŒŒ
 
}
œœ 
private
—— 
void
—— $
EnsureDueDateNotInPast
—— '
(
——' (
DateTime
——( 0
?
——0 1
dueDate
——2 9
)
——9 :
{
““ 
if
”” 

(
”” 
dueDate
”” 
is
”” 
{
”” 
}
”” 
date
”” 
&&
””  "
date
””# '
.
””' (
Date
””( ,
<
””- .
TodayUtc
””/ 7
)
””7 8
{
‘‘ 	
throw
’’ 
new
’’ !
BadRequestException
’’ )
(
’’) *
$str
’’* K
)
’’K L
;
’’L M
}
÷÷ 	
}
◊◊ 
private
ŸŸ 
async
ŸŸ 
Task
ŸŸ '
EnsureCategoryExistsAsync
ŸŸ 0
(
ŸŸ0 1
int
ŸŸ1 4
?
ŸŸ4 5

categoryId
ŸŸ6 @
,
ŸŸ@ A
CancellationToken
ŸŸB S
cancellationToken
ŸŸT e
)
ŸŸe f
{
⁄⁄ 
if
€€ 

(
€€ 

categoryId
€€ 
is
€€ 
{
€€ 
}
€€ 
id
€€  
&&
€€! #
!
€€$ %
await
€€% *
_db
€€+ .
.
€€. /

Categories
€€/ 9
.
€€9 :
AnyAsync
€€: B
(
€€B C
c
€€C D
=>
€€E G
c
€€H I
.
€€I J
Id
€€J L
==
€€M O
id
€€P R
,
€€R S
cancellationToken
€€T e
)
€€e f
)
€€f g
{
‹‹ 	
throw
›› 
new
›› !
BadRequestException
›› )
(
››) *
$"
››* ,
$str
››, 5
{
››5 6
id
››6 8
}
››8 9
$str
››9 I
"
››I J
)
››J K
;
››K L
}
ﬁﬁ 	
}
ﬂﬂ 
private
·· 
static
·· 
string
·· 
?
·· "
NormalizeDescription
·· /
(
··/ 0
string
··0 6
?
··6 7
description
··8 C
)
··C D
=>
··E G
string
‚‚ 
.
‚‚  
IsNullOrWhiteSpace
‚‚ !
(
‚‚! "
description
‚‚" -
)
‚‚- .
?
‚‚/ 0
null
‚‚1 5
:
‚‚6 7
description
‚‚8 C
.
‚‚C D
Trim
‚‚D H
(
‚‚H I
)
‚‚I J
;
‚‚J K
private
‰‰ 
static
‰‰ 
void
‰‰ 
Track
‰‰ 
<
‰‰ 
T
‰‰ 
>
‰‰  
(
‰‰  !
List
ÂÂ 
<
ÂÂ 
string
ÂÂ 
>
ÂÂ 
changes
ÂÂ 
,
ÂÂ 
string
ÊÊ 
field
ÊÊ 
,
ÊÊ 
T
ÁÁ 	
oldValue
ÁÁ
 
,
ÁÁ 
T
ËË 	
newValue
ËË
 
,
ËË 
Action
ÈÈ 
<
ÈÈ 
T
ÈÈ 
>
ÈÈ 
apply
ÈÈ 
,
ÈÈ 
bool
ÍÍ 

showValues
ÍÍ 
=
ÍÍ 
true
ÍÍ 
,
ÍÍ 
Func
ÎÎ 
<
ÎÎ 
T
ÎÎ 
,
ÎÎ 
string
ÎÎ 
>
ÎÎ 
?
ÎÎ 
format
ÎÎ 
=
ÎÎ  !
null
ÎÎ" &
)
ÎÎ& '
{
ÏÏ 
if
ÌÌ 

(
ÌÌ 
EqualityComparer
ÌÌ 
<
ÌÌ 
T
ÌÌ 
>
ÌÌ 
.
ÌÌ  
Default
ÌÌ  '
.
ÌÌ' (
Equals
ÌÌ( .
(
ÌÌ. /
oldValue
ÌÌ/ 7
,
ÌÌ7 8
newValue
ÌÌ9 A
)
ÌÌA B
)
ÌÌB C
{
ÓÓ 	
return
ÔÔ 
;
ÔÔ 
}
 	
format
ÚÚ 
??=
ÚÚ 
v
ÚÚ 
=>
ÚÚ 
v
ÚÚ 
?
ÚÚ 
.
ÚÚ 
ToString
ÚÚ #
(
ÚÚ# $
)
ÚÚ$ %
??
ÚÚ& (
$str
ÚÚ) /
;
ÚÚ/ 0
changes
ÛÛ 
.
ÛÛ 
Add
ÛÛ 
(
ÛÛ 

showValues
ÛÛ 
?
ÛÛ  
$"
ÛÛ! #
{
ÛÛ# $
field
ÛÛ$ )
}
ÛÛ) *
$str
ÛÛ* ,
{
ÛÛ, -
format
ÛÛ- 3
(
ÛÛ3 4
oldValue
ÛÛ4 <
)
ÛÛ< =
}
ÛÛ= >
$str
ÛÛ> A
{
ÛÛA B
format
ÛÛB H
(
ÛÛH I
newValue
ÛÛI Q
)
ÛÛQ R
}
ÛÛR S
"
ÛÛS T
:
ÛÛU V
$"
ÛÛW Y
{
ÛÛY Z
field
ÛÛZ _
}
ÛÛ_ `
$str
ÛÛ` h
"
ÛÛh i
)
ÛÛi j
;
ÛÛj k
apply
ÙÙ 
(
ÙÙ 
newValue
ÙÙ 
)
ÙÙ 
;
ÙÙ 
}
ıı 
private
˜˜ 
static
˜˜ 
NotFoundException
˜˜ $
TaskNotFound
˜˜% 1
(
˜˜1 2
int
˜˜2 5
taskId
˜˜6 <
)
˜˜< =
=>
˜˜> @
new
˜˜A D
(
˜˜D E
$"
˜˜E G
$str
˜˜G L
{
˜˜L M
taskId
˜˜M S
}
˜˜S T
$str
˜˜T c
"
˜˜c d
)
˜˜d e
;
˜˜e f
private
˘˘ 
static
˘˘ 

IQueryable
˘˘ 
<
˘˘ 
TaskItem
˘˘ &
>
˘˘& '
ApplySorting
˘˘( 4
(
˘˘4 5

IQueryable
˘˘5 ?
<
˘˘? @
TaskItem
˘˘@ H
>
˘˘H I
tasks
˘˘J O
,
˘˘O P
TaskSortField
˘˘Q ^
sortBy
˘˘_ e
,
˘˘e f
SortDirection
˘˘g t
	direction
˘˘u ~
)
˘˘~ 
{
˙˙ 

Expression
¸¸ 
<
¸¸ 
Func
¸¸ 
<
¸¸ 
TaskItem
¸¸  
,
¸¸  !
int
¸¸" %
>
¸¸% &
>
¸¸& '
priorityRank
¸¸( 4
=
¸¸5 6
t
¸¸7 8
=>
¸¸9 ;
t
˝˝ 
.
˝˝ 
Priority
˝˝ 
==
˝˝ 
TaskPriority
˝˝ &
.
˝˝& '
Critical
˝˝' /
?
˝˝0 1
$num
˝˝2 3
:
˝˝4 5
t
˛˛ 
.
˛˛ 
Priority
˛˛ 
==
˛˛ 
TaskPriority
˛˛ &
.
˛˛& '
High
˛˛' +
?
˛˛, -
$num
˛˛. /
:
˛˛0 1
t
ˇˇ 
.
ˇˇ 
Priority
ˇˇ 
==
ˇˇ 
TaskPriority
ˇˇ &
.
ˇˇ& '
Medium
ˇˇ' -
?
ˇˇ. /
$num
ˇˇ0 1
:
ˇˇ2 3
$num
ˇˇ4 5
;
ˇˇ5 6

Expression
ÄÄ 
<
ÄÄ 
Func
ÄÄ 
<
ÄÄ 
TaskItem
ÄÄ  
,
ÄÄ  !
int
ÄÄ" %
>
ÄÄ% &
>
ÄÄ& '

statusRank
ÄÄ( 2
=
ÄÄ3 4
t
ÄÄ5 6
=>
ÄÄ7 9
t
ÅÅ 
.
ÅÅ 
Status
ÅÅ 
==
ÅÅ 
TaskItemStatus
ÅÅ &
.
ÅÅ& '
	Completed
ÅÅ' 0
?
ÅÅ1 2
$num
ÅÅ3 4
:
ÅÅ5 6
t
ÇÇ 
.
ÇÇ 
Status
ÇÇ 
==
ÇÇ 
TaskItemStatus
ÇÇ &
.
ÇÇ& '

InProgress
ÇÇ' 1
?
ÇÇ2 3
$num
ÇÇ4 5
:
ÇÇ6 7
$num
ÇÇ8 9
;
ÇÇ9 :
var
ÑÑ 
	ascending
ÑÑ 
=
ÑÑ 
	direction
ÑÑ !
==
ÑÑ" $
SortDirection
ÑÑ% 2
.
ÑÑ2 3
Asc
ÑÑ3 6
;
ÑÑ6 7
var
ÖÖ 
sorted
ÖÖ 
=
ÖÖ 
sortBy
ÖÖ 
switch
ÖÖ "
{
ÜÜ 	
TaskSortField
áá 
.
áá 
DueDate
áá !
=>
áá" $
	ascending
áá% .
?
ââ 
tasks
ââ 
.
ââ 
OrderBy
ââ 
(
ââ  
t
ââ  !
=>
ââ" $
t
ââ% &
.
ââ& '
DueDate
ââ' .
==
ââ/ 1
null
ââ2 6
)
ââ6 7
.
ââ7 8
ThenBy
ââ8 >
(
ââ> ?
t
ââ? @
=>
ââA C
t
ââD E
.
ââE F
DueDate
ââF M
)
ââM N
:
ää 
tasks
ää 
.
ää 
OrderByDescending
ää )
(
ää) *
t
ää* +
=>
ää, .
t
ää/ 0
.
ää0 1
DueDate
ää1 8
)
ää8 9
,
ää9 :
TaskSortField
ãã 
.
ãã 
Priority
ãã "
=>
ãã# %
	ascending
ãã& /
?
ãã0 1
tasks
ãã2 7
.
ãã7 8
OrderBy
ãã8 ?
(
ãã? @
priorityRank
ãã@ L
)
ããL M
:
ããN O
tasks
ããP U
.
ããU V
OrderByDescending
ããV g
(
ããg h
priorityRank
ããh t
)
ããt u
,
ããu v
TaskSortField
åå 
.
åå 
Status
åå  
=>
åå! #
	ascending
åå$ -
?
åå. /
tasks
åå0 5
.
åå5 6
OrderBy
åå6 =
(
åå= >

statusRank
åå> H
)
ååH I
:
ååJ K
tasks
ååL Q
.
ååQ R
OrderByDescending
ååR c
(
ååc d

statusRank
ååd n
)
åån o
,
ååo p
TaskSortField
çç 
.
çç 
Title
çç 
=>
çç  "
	ascending
çç# ,
?
çç- .
tasks
çç/ 4
.
çç4 5
OrderBy
çç5 <
(
çç< =
t
çç= >
=>
çç? A
t
ççB C
.
ççC D
Title
ççD I
)
ççI J
:
ççK L
tasks
ççM R
.
ççR S
OrderByDescending
ççS d
(
ççd e
t
ççe f
=>
ççg i
t
ççj k
.
ççk l
Title
ççl q
)
ççq r
,
ççr s
_
éé 
=>
éé 
	ascending
éé 
?
éé 
tasks
éé "
.
éé" #
OrderBy
éé# *
(
éé* +
t
éé+ ,
=>
éé- /
t
éé0 1
.
éé1 2
	CreatedAt
éé2 ;
)
éé; <
:
éé= >
tasks
éé? D
.
ééD E
OrderByDescending
ééE V
(
ééV W
t
ééW X
=>
ééY [
t
éé\ ]
.
éé] ^
	CreatedAt
éé^ g
)
éég h
,
ééh i
}
èè 	
;
èè	 

return
íí 
sorted
íí 
.
íí 
ThenBy
íí 
(
íí 
t
íí 
=>
íí !
t
íí" #
.
íí# $
Id
íí$ &
)
íí& '
;
íí' (
}
ìì 
private
ññ 

Expression
ññ 
<
ññ 
Func
ññ 
<
ññ 
TaskItem
ññ $
,
ññ$ %
TaskDto
ññ& -
>
ññ- .
>
ññ. /
ToDto
ññ0 5
(
ññ5 6
)
ññ6 7
{
óó 
var
òò 
userId
òò 
=
òò 
_currentUser
òò !
.
òò! "
UserId
òò" (
;
òò( )
var
ôô 
isAdmin
ôô 
=
ôô 
_currentUser
ôô "
.
ôô" #
IsAdmin
ôô# *
;
ôô* +
var
öö 
today
öö 
=
öö 
TodayUtc
öö 
;
öö 
return
úú 
t
úú 
=>
úú 
new
úú 
TaskDto
úú 
(
úú  
t
ùù 
.
ùù 
Id
ùù 
,
ùù 
t
ûû 
.
ûû 
Title
ûû 
,
ûû 
t
üü 
.
üü 
Description
üü 
,
üü 
t
†† 
.
†† 
Status
†† 
.
†† 
ToString
†† 
(
†† 
)
†† 
,
††  
t
°° 
.
°° 
Priority
°° 
.
°° 
ToString
°° 
(
°°  
)
°°  !
,
°°! "
t
¢¢ 
.
¢¢ 
DueDate
¢¢ 
,
¢¢ 
t
££ 
.
££ 
DueDate
££ 
!=
££ 
null
££ 
&&
££  
t
££! "
.
££" #
DueDate
££# *
<
££+ ,
today
££- 2
&&
££3 5
t
££6 7
.
££7 8
Status
££8 >
!=
££? A
TaskItemStatus
££B P
.
££P Q
	Completed
££Q Z
,
££Z [
t
§§ 
.
§§ 
Category
§§ 
==
§§ 
null
§§ 
?
§§  
null
§§! %
:
§§& '
new
§§( + 
CategorySummaryDto
§§, >
(
§§> ?
t
§§? @
.
§§@ A
Category
§§A I
.
§§I J
Id
§§J L
,
§§L M
t
§§N O
.
§§O P
Category
§§P X
.
§§X Y
Name
§§Y ]
)
§§] ^
,
§§^ _
t
•• 
.
•• 
AssignedToUser
•• 
==
•• 
null
••  $
?
••% &
null
••' +
:
••, -
new
••. 1
UserSummaryDto
••2 @
(
••@ A
t
••A B
.
••B C
AssignedToUser
••C Q
.
••Q R
Id
••R T
,
••T U
t
••V W
.
••W X
AssignedToUser
••X f
.
••f g
FullName
••g o
,
••o p
t
••q r
.
••r s
AssignedToUser••s Å
.••Å Ç
Email••Ç á
)••á à
,••à â
t
¶¶ 
.
¶¶ 
CreatedByUser
¶¶ 
==
¶¶ 
null
¶¶ #
?
¶¶$ %
null
¶¶& *
:
¶¶+ ,
new
¶¶- 0
UserSummaryDto
¶¶1 ?
(
¶¶? @
t
¶¶@ A
.
¶¶A B
CreatedByUser
¶¶B O
.
¶¶O P
Id
¶¶P R
,
¶¶R S
t
¶¶T U
.
¶¶U V
CreatedByUser
¶¶V c
.
¶¶c d
FullName
¶¶d l
,
¶¶l m
t
¶¶n o
.
¶¶o p
CreatedByUser
¶¶p }
.
¶¶} ~
Email¶¶~ É
)¶¶É Ñ
,¶¶Ñ Ö
t
ßß 
.
ßß 
	CreatedAt
ßß 
,
ßß 
t
®® 
.
®® 
	UpdatedAt
®® 
,
®® 
t
©© 
.
©© 
CompletedAt
©© 
,
©© 
new
™™  
TaskPermissionsDto
™™ "
(
™™" #
isAdmin
´´ 
||
´´ 
t
´´ 
.
´´ 
CreatedByUserId
´´ ,
==
´´- /
userId
´´0 6
,
´´6 7
isAdmin
¨¨ 
||
¨¨ 
t
¨¨ 
.
¨¨ 
CreatedByUserId
¨¨ ,
==
¨¨- /
userId
¨¨0 6
||
¨¨7 9
t
¨¨: ;
.
¨¨; <
AssignedToUserId
¨¨< L
==
¨¨M O
userId
¨¨P V
,
¨¨V W
isAdmin
≠≠ 
||
≠≠ 
t
≠≠ 
.
≠≠ 
CreatedByUserId
≠≠ ,
==
≠≠- /
userId
≠≠0 6
)
≠≠6 7
)
≠≠7 8
;
≠≠8 9
}
ÆÆ 
}ØØ ¥
d/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Services/IPasswordHasher.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Services %
;% &
public 
	interface 
IPasswordHasher  
{ 
string 

Hash 
( 
string 
password 
)  
;  !
bool 
Verify	 
( 
string 
password 
,  
string! '
passwordHash( 4
)4 5
;5 6
} 
public 
sealed 
class  
BCryptPasswordHasher (
:) *
IPasswordHasher+ :
{ 
private 
const 
int 

WorkFactor  
=! "
$num# %
;% &
public 

string 
Hash 
( 
string 
password &
)& '
{ 
ArgumentException 
. 
ThrowIfNullOrEmpty ,
(, -
password- 5
)5 6
;6 7
return 
BCrypt 
. 
Net 
. 
BCrypt  
.  ! 
EnhancedHashPassword! 5
(5 6
password6 >
,> ?

WorkFactor@ J
)J K
;K L
} 
public 

bool 
Verify 
( 
string 
password &
,& '
string( .
passwordHash/ ;
); <
{ 
if 

( 
string 
. 
IsNullOrEmpty  
(  !
password! )
)) *
||+ -
string. 4
.4 5
IsNullOrEmpty5 B
(B C
passwordHashC O
)O P
)P Q
{ 	
return 
false 
; 
} 	
return   
BCrypt   
.   
Net   
.   
BCrypt    
.    !
EnhancedVerify  ! /
(  / 0
password  0 8
,  8 9
passwordHash  : F
)  F G
;  G H
}!! 
}"" ¯™
e/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Services/DashboardService.cs
	namespace		 	
TaskManagement		
 
.		 
Api		 
.		 
Services		 %
;		% &
public 
	interface 
IDashboardService "
{ 
Task 
< 	
DashboardStatsDto	 
> 
GetStatsAsync )
() *
CancellationToken* ;
cancellationToken< M
=N O
defaultP W
)W X
;X Y
Task 
< 	
AdminOverviewDto	 
> !
GetAdminOverviewAsync 0
(0 1
CancellationToken1 B
cancellationTokenC T
=U V
defaultW ^
)^ _
;_ `
Task 
< 	
MyOverviewDto	 
> 
GetMyOverviewAsync *
(* +
CancellationToken+ <
cancellationToken= N
=O P
defaultQ X
)X Y
;Y Z
} 
public 
sealed 
class 
DashboardService $
:% &
IDashboardService' 8
{ 
public 

const 
int 
WorkloadSize !
=" #
$num$ &
;& '
public   

const   
int   
ActivitySize   !
=  " #
$num  $ &
;  & '
public## 

const## 
int## 

UpNextSize## 
=##  !
$num##" #
;### $
private%% 
readonly%% 
AppDbContext%% !
_db%%" %
;%%% &
private&& 
readonly&& 
ICurrentUser&& !
_currentUser&&" .
;&&. /
private'' 
readonly'' 
TimeProvider'' !
_timeProvider''" /
;''/ 0
public)) 

DashboardService)) 
()) 
AppDbContext)) (
db))) +
,))+ ,
ICurrentUser))- 9
currentUser)): E
,))E F
TimeProvider))G S
timeProvider))T `
)))` a
{** 
_db++ 
=++ 
db++ 
??++ 
throw++ 
new++ !
ArgumentNullException++ 3
(++3 4
nameof++4 :
(++: ;
db++; =
)++= >
)++> ?
;++? @
_currentUser,, 
=,, 
currentUser,, "
??,,# %
throw,,& +
new,,, /!
ArgumentNullException,,0 E
(,,E F
nameof,,F L
(,,L M
currentUser,,M X
),,X Y
),,Y Z
;,,Z [
_timeProvider-- 
=-- 
timeProvider-- $
??--% '
throw--( -
new--. 1!
ArgumentNullException--2 G
(--G H
nameof--H N
(--N O
timeProvider--O [
)--[ \
)--\ ]
;--] ^
}.. 
public00 

async00 
Task00 
<00 
DashboardStatsDto00 '
>00' (
GetStatsAsync00) 6
(006 7
CancellationToken007 H
cancellationToken00I Z
=00[ \
default00] d
)00d e
{11 
var22 
tasks22 
=22 
_db22 
.22 
Tasks22 
.22 
AsNoTracking22 *
(22* +
)22+ ,
;22, -
if33 

(33 
!33 
_currentUser33 
.33 
IsAdmin33 !
)33! "
{44 	
var55 
userId55 
=55 
_currentUser55 %
.55% &
UserId55& ,
;55, -
tasks66 
=66 
tasks66 
.66 
Where66 
(66  
t66  !
=>66" $
t66% &
.66& '
CreatedByUserId66' 6
==667 9
userId66: @
||66A C
t66D E
.66E F
AssignedToUserId66F V
==66W Y
userId66Z `
)66` a
;66a b
}77 	
var99 
today99 
=99 
_timeProvider99 !
.99! "
	GetUtcNow99" +
(99+ ,
)99, -
.99- .
UtcDateTime99. 9
.999 :
Date99: >
;99> ?
var:: 
weekEnd:: 
=:: 
today:: 
.:: 
AddDays:: #
(::# $
$num::$ %
)::% &
;::& '
var@@ 
groups@@ 
=@@ 
await@@ 
tasks@@  
.AA 
GroupByAA 
(AA 
tAA 
=>AA 
newAA 
{BB 
tCC 
.CC 
StatusCC 
,CC 
tDD 
.DD 
PriorityDD 
,DD 

CategoryIdFF 
=FF 
tFF 
.FF 
CategoryFF '
==FF( *
nullFF+ /
?FF0 1
nullFF2 6
:FF7 8
(FF9 :
intFF: =
?FF= >
)FF> ?
tFF? @
.FF@ A
CategoryFFA I
.FFI J
IdFFJ L
,FFL M
CategoryNameGG 
=GG 
tGG  
.GG  !
CategoryGG! )
==GG* ,
nullGG- 1
?GG2 3
nullGG4 8
:GG9 :
tGG; <
.GG< =
CategoryGG= E
.GGE F
NameGGF J
,GGJ K
DueHH 
=HH 
tHH 
.HH 
DueDateHH 
==HH  "
nullHH# '
?HH( )
	DueBucketHH* 3
.HH3 4
NoneHH4 8
:II 
tII 
.II 
DueDateII 
<II  !
todayII" '
?II( )
	DueBucketII* 3
.II3 4
OverdueII4 ;
:JJ 
tJJ 
.JJ 
DueDateJJ 
==JJ  "
todayJJ# (
?JJ) *
	DueBucketJJ+ 4
.JJ4 5
TodayJJ5 :
:KK 
tKK 
.KK 
DueDateKK 
<KK  !
weekEndKK" )
?KK* +
	DueBucketKK, 5
.KK5 6
ThisWeekKK6 >
:LL 
	DueBucketLL 
.LL  
LaterLL  %
,LL% &
}MM 
)MM 
.NN 
SelectNN 
(NN 
gNN 
=>NN 
newNN 
{NN 
gNN  
.NN  !
KeyNN! $
.NN$ %
StatusNN% +
,NN+ ,
gNN- .
.NN. /
KeyNN/ 2
.NN2 3
PriorityNN3 ;
,NN; <
gNN= >
.NN> ?
KeyNN? B
.NNB C

CategoryIdNNC M
,NNM N
gNNO P
.NNP Q
KeyNNQ T
.NNT U
CategoryNameNNU a
,NNa b
gNNc d
.NNd e
KeyNNe h
.NNh i
DueNNi l
,NNl m
CountNNn s
=NNt u
gNNv w
.NNw x
CountNNx }
(NN} ~
)NN~ 
}
NNÄ Å
)
NNÅ Ç
.OO 
ToListAsyncOO 
(OO 
cancellationTokenOO *
)OO* +
;OO+ ,
intQQ 
SumQQ 
(QQ 
FuncQQ 
<QQ 
TaskItemStatusQQ #
,QQ# $
TaskPriorityQQ% 1
,QQ1 2
	DueBucketQQ3 <
,QQ< =
boolQQ> B
>QQB C
	predicateQQD M
)QQM N
=>QQO Q
groupsRR 
.RR 
WhereRR 
(RR 
gRR 
=>RR 
	predicateRR '
(RR' (
gRR( )
.RR) *
StatusRR* 0
,RR0 1
gRR2 3
.RR3 4
PriorityRR4 <
,RR< =
gRR> ?
.RR? @
DueRR@ C
)RRC D
)RRD E
.RRE F
SumRRF I
(RRI J
gRRJ K
=>RRL N
gRRO P
.RRP Q
CountRRQ V
)RRV W
;RRW X
varTT 
pendingTT 
=TT 
SumTT 
(TT 
(TT 
sTT 
,TT 
_TT 
,TT  
_TT! "
)TT" #
=>TT$ &
sTT' (
==TT) +
TaskItemStatusTT, :
.TT: ;
PendingTT; B
)TTB C
;TTC D
varUU 

inProgressUU 
=UU 
SumUU 
(UU 
(UU 
sUU 
,UU  
_UU! "
,UU" #
_UU$ %
)UU% &
=>UU' )
sUU* +
==UU, .
TaskItemStatusUU/ =
.UU= >

InProgressUU> H
)UUH I
;UUI J
varVV 
	completedVV 
=VV 
SumVV 
(VV 
(VV 
sVV 
,VV 
_VV  !
,VV! "
_VV# $
)VV$ %
=>VV& (
sVV) *
==VV+ -
TaskItemStatusVV. <
.VV< =
	CompletedVV= F
)VVF G
;VVG H
varWW 
totalWW 
=WW 
pendingWW 
+WW 

inProgressWW (
+WW) *
	completedWW+ 4
;WW4 5
varYY 
overdueYY 
=YY 
SumYY 
(YY 
(YY 
sYY 
,YY 
_YY 
,YY  
dYY! "
)YY" #
=>YY$ &
sYY' (
!=YY) +
TaskItemStatusYY, :
.YY: ;
	CompletedYY; D
&&YYE G
dYYH I
==YYJ L
	DueBucketYYM V
.YYV W
OverdueYYW ^
)YY^ _
;YY_ `
varZZ 
dueTodayZZ 
=ZZ 
SumZZ 
(ZZ 
(ZZ 
sZZ 
,ZZ 
_ZZ  
,ZZ  !
dZZ" #
)ZZ# $
=>ZZ% '
sZZ( )
!=ZZ* ,
TaskItemStatusZZ- ;
.ZZ; <
	CompletedZZ< E
&&ZZF H
dZZI J
==ZZK M
	DueBucketZZN W
.ZZW X
TodayZZX ]
)ZZ] ^
;ZZ^ _
var[[ 
dueThisWeek[[ 
=[[ 
Sum[[ 
([[ 
([[ 
s[[  
,[[  !
_[[" #
,[[# $
d[[% &
)[[& '
=>[[( *
s[[+ ,
!=[[- /
TaskItemStatus[[0 >
.[[> ?
	Completed[[? H
&&[[I K
d[[L M
is[[N P
	DueBucket[[Q Z
.[[Z [
Today[[[ `
or[[a c
	DueBucket[[d m
.[[m n
ThisWeek[[n v
)[[v w
;[[w x
var]] 

byCategory]] 
=]] 
groups]] 
.^^ 
GroupBy^^ 
(^^ 
g^^ 
=>^^ 
(^^ 
g^^ 
.^^ 

CategoryId^^ '
,^^' (
g^^) *
.^^* +
CategoryName^^+ 7
)^^7 8
)^^8 9
.__ 
Select__ 
(__ 
c__ 
=>__ 
new__ 
CategoryCountDto__ -
(__- .
c__. /
.__/ 0
Key__0 3
.__3 4

CategoryId__4 >
,__> ?
c__@ A
.__A B
Key__B E
.__E F
CategoryName__F R
??__S U
$str__V e
,__e f
c__g h
.__h i
Sum__i l
(__l m
g__m n
=>__o q
g__r s
.__s t
Count__t y
)__y z
)__z {
)__{ |
.`` 
ToList`` 
(`` 
)`` 
;`` 
varcc 

byPrioritycc 
=cc 
Enumcc 
.cc 
	GetValuescc '
<cc' (
TaskPrioritycc( 4
>cc4 5
(cc5 6
)cc6 7
.dd 
ToDictionarydd 
(dd 
pdd 
=>dd 
pdd  
.dd  !
ToStringdd! )
(dd) *
)dd* +
,dd+ ,
pdd- .
=>dd/ 1
Sumdd2 5
(dd5 6
(dd6 7
_dd7 8
,dd8 9
prioritydd: B
,ddB C
_ddD E
)ddE F
=>ddG I
priorityddJ R
==ddS U
pddV W
)ddW X
)ddX Y
;ddY Z
returnff 
newff 
DashboardStatsDtoff $
(ff$ %
Scopegg 
:gg 
_currentUsergg 
.gg  
IsAdmingg  '
?gg( )
$strgg* /
:gg0 1
$strgg2 8
,gg8 9
Totalhh 
:hh 
totalhh 
,hh 
Pendingii 
:ii 
pendingii 
,ii 

InProgressjj 
:jj 

inProgressjj "
,jj" #
	Completedkk 
:kk 
	completedkk  
,kk  !
Overduell 
:ll 
overduell 
,ll 
DueTodaymm 
:mm 
dueTodaymm 
,mm 
DueThisWeeknn 
:nn 
dueThisWeeknn $
,nn$ %
CompletionRateoo 
:oo 
totaloo !
==oo" $
$numoo% &
?oo' (
$numoo) *
:oo+ ,
Mathoo- 1
.oo1 2
Roundoo2 7
(oo7 8
	completedoo8 A
*ooB C
$numooD I
/ooJ K
totalooL Q
,ooQ R
$numooS T
)ooT U
,ooU V

ByPrioritypp 
:pp 

byPrioritypp "
,pp" #

ByCategoryqq 
:qq 

byCategoryqq "
.qq" #
OrderByDescendingqq# 4
(qq4 5
cqq5 6
=>qq7 9
cqq: ;
.qq; <
Countqq< A
)qqA B
.qqB C
ThenByqqC I
(qqI J
cqqJ K
=>qqL N
cqqO P
.qqP Q
NameqqQ U
,qqU V
StringComparerqqW e
.qqe f
Ordinalqqf m
)qqm n
.qqn o
ToListqqo u
(qqu v
)qqv w
)qqw x
;qqx y
}rr 
publictt 

asynctt 
Tasktt 
<tt 
AdminOverviewDtott &
>tt& '!
GetAdminOverviewAsynctt( =
(tt= >
CancellationTokentt> O
cancellationTokenttP a
=ttb c
defaultttd k
)ttk l
{uu 
ifww 

(ww 
!ww 
_currentUserww 
.ww 
IsAdminww !
)ww! "
{xx 	
throwyy 
newyy 
ForbiddenExceptionyy (
(yy( )
$stryy) S
)yyS T
;yyT U
}zz 	
var|| 
now|| 
=|| 
_timeProvider|| 
.||  
	GetUtcNow||  )
(||) *
)||* +
.||+ ,
UtcDateTime||, 7
;||7 8
var}} 
today}} 
=}} 
now}} 
.}} 
Date}} 
;}} 
var~~ 
since~~ 
=~~ 
now~~ 
.~~ 
AddDays~~ 
(~~  
-~~  !
$num~~! "
)~~" #
;~~# $
var
ÄÄ 
roles
ÄÄ 
=
ÄÄ 
await
ÄÄ 
_db
ÄÄ 
.
ÄÄ 
Users
ÄÄ #
.
ÄÄ# $
AsNoTracking
ÄÄ$ 0
(
ÄÄ0 1
)
ÄÄ1 2
.
ÅÅ 
GroupBy
ÅÅ 
(
ÅÅ 
u
ÅÅ 
=>
ÅÅ 
u
ÅÅ 
.
ÅÅ 
Role
ÅÅ  
)
ÅÅ  !
.
ÇÇ 
Select
ÇÇ 
(
ÇÇ 
g
ÇÇ 
=>
ÇÇ 
new
ÇÇ 
{
ÇÇ 
Role
ÇÇ #
=
ÇÇ$ %
g
ÇÇ& '
.
ÇÇ' (
Key
ÇÇ( +
,
ÇÇ+ ,
Count
ÇÇ- 2
=
ÇÇ3 4
g
ÇÇ5 6
.
ÇÇ6 7
Count
ÇÇ7 <
(
ÇÇ< =
)
ÇÇ= >
}
ÇÇ? @
)
ÇÇ@ A
.
ÉÉ 
ToListAsync
ÉÉ 
(
ÉÉ 
cancellationToken
ÉÉ *
)
ÉÉ* +
;
ÉÉ+ ,
var
ÑÑ 
newUsers
ÑÑ 
=
ÑÑ 
await
ÑÑ 
_db
ÑÑ  
.
ÑÑ  !
Users
ÑÑ! &
.
ÑÑ& '
AsNoTracking
ÑÑ' 3
(
ÑÑ3 4
)
ÑÑ4 5
.
ÑÑ5 6

CountAsync
ÑÑ6 @
(
ÑÑ@ A
u
ÑÑA B
=>
ÑÑC E
u
ÑÑF G
.
ÑÑG H
	CreatedAt
ÑÑH Q
>=
ÑÑR T
since
ÑÑU Z
,
ÑÑZ [
cancellationToken
ÑÑ\ m
)
ÑÑm n
;
ÑÑn o
var
ÖÖ 
admins
ÖÖ 
=
ÖÖ 
roles
ÖÖ 
.
ÖÖ 
Where
ÖÖ  
(
ÖÖ  !
r
ÖÖ! "
=>
ÖÖ# %
r
ÖÖ& '
.
ÖÖ' (
Role
ÖÖ( ,
==
ÖÖ- /
UserRole
ÖÖ0 8
.
ÖÖ8 9
Admin
ÖÖ9 >
)
ÖÖ> ?
.
ÖÖ? @
Sum
ÖÖ@ C
(
ÖÖC D
r
ÖÖD E
=>
ÖÖF H
r
ÖÖI J
.
ÖÖJ K
Count
ÖÖK P
)
ÖÖP Q
;
ÖÖQ R
var
ÜÜ 
regular
ÜÜ 
=
ÜÜ 
roles
ÜÜ 
.
ÜÜ 
Where
ÜÜ !
(
ÜÜ! "
r
ÜÜ" #
=>
ÜÜ$ &
r
ÜÜ' (
.
ÜÜ( )
Role
ÜÜ) -
==
ÜÜ. 0
UserRole
ÜÜ1 9
.
ÜÜ9 :
User
ÜÜ: >
)
ÜÜ> ?
.
ÜÜ? @
Sum
ÜÜ@ C
(
ÜÜC D
r
ÜÜD E
=>
ÜÜF H
r
ÜÜI J
.
ÜÜJ K
Count
ÜÜK P
)
ÜÜP Q
;
ÜÜQ R
var
àà 
unassignedOpen
àà 
=
àà 
await
àà "
_db
àà# &
.
àà& '
Tasks
àà' ,
.
àà, -
AsNoTracking
àà- 9
(
àà9 :
)
àà: ;
.
ââ 

CountAsync
ââ 
(
ââ 
t
ââ 
=>
ââ 
t
ââ 
.
ââ 
AssignedToUserId
ââ /
==
ââ0 2
null
ââ3 7
&&
ââ8 :
t
ââ; <
.
ââ< =
Status
ââ= C
!=
ââD F
TaskItemStatus
ââG U
.
ââU V
	Completed
ââV _
,
ââ_ `
cancellationToken
ââa r
)
ââr s
;
ââs t
return
ãã 
new
ãã 
AdminOverviewDto
ãã #
(
ãã# $
new
åå 
UserCountsDto
åå 
(
åå 
admins
åå $
+
åå% &
regular
åå' .
,
åå. /
admins
åå0 6
,
åå6 7
regular
åå8 ?
,
åå? @
newUsers
ååA I
)
ååI J
,
ååJ K
unassignedOpen
çç 
,
çç 
await
éé 
WorkloadAsync
éé 
(
éé  
today
éé  %
,
éé% &
since
éé' ,
,
éé, -
cancellationToken
éé. ?
)
éé? @
,
éé@ A
await
èè !
RecentActivityAsync
èè %
(
èè% &
_db
èè& )
.
èè) *
Tasks
èè* /
.
èè/ 0
AsNoTracking
èè0 <
(
èè< =
)
èè= >
,
èè> ?
cancellationToken
èè@ Q
)
èèQ R
)
èèR S
;
èèS T
}
êê 
public
íí 

async
íí 
Task
íí 
<
íí 
MyOverviewDto
íí #
>
íí# $ 
GetMyOverviewAsync
íí% 7
(
íí7 8
CancellationToken
íí8 I
cancellationToken
ííJ [
=
íí\ ]
default
íí^ e
)
ííe f
{
ìì 
var
îî 
userId
îî 
=
îî 
_currentUser
îî !
.
îî! "
UserId
îî" (
;
îî( )
var
ïï 
now
ïï 
=
ïï 
_timeProvider
ïï 
.
ïï  
	GetUtcNow
ïï  )
(
ïï) *
)
ïï* +
.
ïï+ ,
UtcDateTime
ïï, 7
;
ïï7 8
var
ññ 
today
ññ 
=
ññ 
now
ññ 
.
ññ 
Date
ññ 
;
ññ 
var
óó 
since
óó 
=
óó 
now
óó 
.
óó 
AddDays
óó 
(
óó  
-
óó  !
$num
óó! "
)
óó" #
;
óó# $
var
ôô 
mine
ôô 
=
ôô 
_db
ôô 
.
ôô 
Tasks
ôô 
.
ôô 
AsNoTracking
ôô )
(
ôô) *
)
ôô* +
.
ôô+ ,
Where
ôô, 1
(
ôô1 2
t
ôô2 3
=>
ôô4 6
t
ôô7 8
.
ôô8 9
CreatedByUserId
ôô9 H
==
ôôI K
userId
ôôL R
||
ôôS U
t
ôôV W
.
ôôW X
AssignedToUserId
ôôX h
==
ôôi k
userId
ôôl r
)
ôôr s
;
ôôs t
var
ùù 
rows
ùù 
=
ùù 
await
ùù 
mine
ùù 
.
ûû 
GroupBy
ûû 
(
ûû 
_
ûû 
=>
ûû 
$num
ûû 
)
ûû 
.
üü 
Select
üü 
(
üü 
g
üü 
=>
üü 
new
üü 
{
†† 
AssignedOpen
°° 
=
°° 
g
°°  
.
°°  !
Count
°°! &
(
°°& '
t
°°' (
=>
°°) +
t
°°, -
.
°°- .
AssignedToUserId
°°. >
==
°°? A
userId
°°B H
&&
°°I K
t
°°L M
.
°°M N
Status
°°N T
!=
°°U W
TaskItemStatus
°°X f
.
°°f g
	Completed
°°g p
)
°°p q
,
°°q r
CreatedOpen
¢¢ 
=
¢¢ 
g
¢¢ 
.
¢¢  
Count
¢¢  %
(
¢¢% &
t
¢¢& '
=>
¢¢( *
t
¢¢+ ,
.
¢¢, -
CreatedByUserId
¢¢- <
==
¢¢= ?
userId
¢¢@ F
&&
¢¢G I
t
¢¢J K
.
¢¢K L
Status
¢¢L R
!=
¢¢S U
TaskItemStatus
¢¢V d
.
¢¢d e
	Completed
¢¢e n
)
¢¢n o
,
¢¢o p
	Completed
££ 
=
££ 
g
££ 
.
££ 
Count
££ #
(
££# $
t
££$ %
=>
££& (
t
££) *
.
££* +
AssignedToUserId
££+ ;
==
££< >
userId
££? E
&&
££F H
t
££I J
.
££J K
Status
££K Q
==
££R T
TaskItemStatus
££U c
.
££c d
	Completed
££d m
&&
§§ 
t
§§ 
.
§§ 
CompletedAt
§§ $
!=
§§% '
null
§§( ,
&&
§§- /
t
§§0 1
.
§§1 2
CompletedAt
§§2 =
>=
§§> @
since
§§A F
)
§§F G
,
§§G H
}
•• 
)
•• 
.
¶¶ 
ToListAsync
¶¶ 
(
¶¶ 
cancellationToken
¶¶ *
)
¶¶* +
;
¶¶+ ,
var
ßß 
counts
ßß 
=
ßß 
rows
ßß 
.
ßß 
SingleOrDefault
ßß )
(
ßß) *
)
ßß* +
;
ßß+ ,
var
™™ 
upNext
™™ 
=
™™ 
await
™™ 
_db
™™ 
.
™™ 
Tasks
™™ $
.
™™$ %
AsNoTracking
™™% 1
(
™™1 2
)
™™2 3
.
´´ 
Where
´´ 
(
´´ 
t
´´ 
=>
´´ 
t
´´ 
.
´´ 
AssignedToUserId
´´ *
==
´´+ -
userId
´´. 4
&&
´´5 7
t
´´8 9
.
´´9 :
Status
´´: @
!=
´´A C
TaskItemStatus
´´D R
.
´´R S
	Completed
´´S \
)
´´\ ]
.
¨¨ 
OrderBy
¨¨ 
(
¨¨ 
t
¨¨ 
=>
¨¨ 
t
¨¨ 
.
¨¨ 
DueDate
¨¨ #
==
¨¨$ &
null
¨¨' +
)
¨¨+ ,
.
≠≠ 
ThenBy
≠≠ 
(
≠≠ 
t
≠≠ 
=>
≠≠ 
t
≠≠ 
.
≠≠ 
DueDate
≠≠ "
)
≠≠" #
.
ÆÆ 
ThenByDescending
ÆÆ 
(
ÆÆ 
t
ÆÆ 
=>
ÆÆ  "
t
ÆÆ# $
.
ÆÆ$ %
Priority
ÆÆ% -
)
ÆÆ- .
.
ØØ 
ThenBy
ØØ 
(
ØØ 
t
ØØ 
=>
ØØ 
t
ØØ 
.
ØØ 
Id
ØØ 
)
ØØ 
.
∞∞ 
Take
∞∞ 
(
∞∞ 

UpNextSize
∞∞ 
)
∞∞ 
.
±± 
Select
±± 
(
±± 
t
±± 
=>
±± 
new
±± 
{
±± 
t
±±  
.
±±  !
Id
±±! #
,
±±# $
t
±±% &
.
±±& '
Title
±±' ,
,
±±, -
t
±±. /
.
±±/ 0
Status
±±0 6
,
±±6 7
t
±±8 9
.
±±9 :
Priority
±±: B
,
±±B C
t
±±D E
.
±±E F
DueDate
±±F M
}
±±N O
)
±±O P
.
≤≤ 
ToListAsync
≤≤ 
(
≤≤ 
cancellationToken
≤≤ *
)
≤≤* +
;
≤≤+ ,
return
¥¥ 
new
¥¥ 
MyOverviewDto
¥¥  
(
¥¥  !
counts
µµ 
?
µµ 
.
µµ 
AssignedOpen
µµ  
??
µµ! #
$num
µµ$ %
,
µµ% &
counts
∂∂ 
?
∂∂ 
.
∂∂ 
CreatedOpen
∂∂ 
??
∂∂  "
$num
∂∂# $
,
∂∂$ %
counts
∑∑ 
?
∑∑ 
.
∑∑ 
	Completed
∑∑ 
??
∑∑  
$num
∑∑! "
,
∑∑" #
upNext
∏∏ 
.
∏∏ 
Select
∏∏ 
(
∏∏ 
t
∏∏ 
=>
∏∏ 
new
∏∏ "
UpNextTaskDto
∏∏# 0
(
∏∏0 1
t
ππ 
.
ππ 
Id
ππ 
,
ππ 
t
ππ 
.
ππ 
Title
ππ 
,
ππ 
t
ππ  
.
ππ  !
Status
ππ! '
.
ππ' (
ToString
ππ( 0
(
ππ0 1
)
ππ1 2
,
ππ2 3
t
ππ4 5
.
ππ5 6
Priority
ππ6 >
.
ππ> ?
ToString
ππ? G
(
ππG H
)
ππH I
,
ππI J
t
ππK L
.
ππL M
DueDate
ππM T
,
ππT U
t
ππV W
.
ππW X
DueDate
ππX _
<
ππ` a
today
ππb g
)
ππg h
)
ππh i
.
ππi j
ToList
ππj p
(
ππp q
)
ππq r
,
ππr s
await
∫∫ !
RecentActivityAsync
∫∫ %
(
∫∫% &
mine
∫∫& *
,
∫∫* +
cancellationToken
∫∫, =
)
∫∫= >
)
∫∫> ?
;
∫∫? @
}
ªª 
private
¡¡ 
async
¡¡ 
Task
¡¡ 
<
¡¡ 
IReadOnlyList
¡¡ $
<
¡¡$ %
WorkloadDto
¡¡% 0
>
¡¡0 1
>
¡¡1 2
WorkloadAsync
¡¡3 @
(
¡¡@ A
DateTime
¡¡A I
today
¡¡J O
,
¡¡O P
DateTime
¡¡Q Y
since
¡¡Z _
,
¡¡_ `
CancellationToken
¡¡a r 
cancellationToken¡¡s Ñ
)¡¡Ñ Ö
{
¬¬ 
var
√√ 
perAssignee
√√ 
=
√√ 
await
√√ 
_db
√√  #
.
√√# $
Tasks
√√$ )
.
√√) *
AsNoTracking
√√* 6
(
√√6 7
)
√√7 8
.
ƒƒ 
Where
ƒƒ 
(
ƒƒ 
t
ƒƒ 
=>
ƒƒ 
t
ƒƒ 
.
ƒƒ 
AssignedToUserId
ƒƒ *
!=
ƒƒ+ -
null
ƒƒ. 2
)
ƒƒ2 3
.
≈≈ 
GroupBy
≈≈ 
(
≈≈ 
t
≈≈ 
=>
≈≈ 
t
≈≈ 
.
≈≈ 
AssignedToUserId
≈≈ ,
!
≈≈, -
.
≈≈- .
Value
≈≈. 3
)
≈≈3 4
.
∆∆ 
Select
∆∆ 
(
∆∆ 
g
∆∆ 
=>
∆∆ 
new
∆∆ 
{
«« 
UserId
»» 
=
»» 
g
»» 
.
»» 
Key
»» 
,
»» 
Open
…… 
=
…… 
g
…… 
.
…… 
Count
…… 
(
…… 
t
……  
=>
……! #
t
……$ %
.
……% &
Status
……& ,
!=
……- /
TaskItemStatus
……0 >
.
……> ?
	Completed
……? H
)
……H I
,
……I J

InProgress
   
=
   
g
   
.
   
Count
   $
(
  $ %
t
  % &
=>
  ' )
t
  * +
.
  + ,
Status
  , 2
==
  3 5
TaskItemStatus
  6 D
.
  D E

InProgress
  E O
)
  O P
,
  P Q
Overdue
ÀÀ 
=
ÀÀ 
g
ÀÀ 
.
ÀÀ 
Count
ÀÀ !
(
ÀÀ! "
t
ÀÀ" #
=>
ÀÀ$ &
t
ÀÀ' (
.
ÀÀ( )
Status
ÀÀ) /
!=
ÀÀ0 2
TaskItemStatus
ÀÀ3 A
.
ÀÀA B
	Completed
ÀÀB K
&&
ÀÀL N
t
ÀÀO P
.
ÀÀP Q
DueDate
ÀÀQ X
!=
ÀÀY [
null
ÀÀ\ `
&&
ÀÀa c
t
ÀÀd e
.
ÀÀe f
DueDate
ÀÀf m
<
ÀÀn o
today
ÀÀp u
)
ÀÀu v
,
ÀÀv w
	Completed
ÃÃ 
=
ÃÃ 
g
ÃÃ 
.
ÃÃ 
Count
ÃÃ #
(
ÃÃ# $
t
ÃÃ$ %
=>
ÃÃ& (
t
ÃÃ) *
.
ÃÃ* +
Status
ÃÃ+ 1
==
ÃÃ2 4
TaskItemStatus
ÃÃ5 C
.
ÃÃC D
	Completed
ÃÃD M
&&
ÃÃN P
t
ÃÃQ R
.
ÃÃR S
CompletedAt
ÃÃS ^
!=
ÃÃ_ a
null
ÃÃb f
&&
ÃÃg i
t
ÃÃj k
.
ÃÃk l
CompletedAt
ÃÃl w
>=
ÃÃx z
sinceÃÃ{ Ä
)ÃÃÄ Å
,ÃÃÅ Ç
}
ÕÕ 
)
ÕÕ 
.
ŒŒ 
ToListAsync
ŒŒ 
(
ŒŒ 
cancellationToken
ŒŒ *
)
ŒŒ* +
;
ŒŒ+ ,
var
–– 
ids
–– 
=
–– 
perAssignee
–– 
.
–– 
Select
–– $
(
––$ %
w
––% &
=>
––' )
w
––* +
.
––+ ,
UserId
––, 2
)
––2 3
.
––3 4
ToList
––4 :
(
––: ;
)
––; <
;
––< =
var
““ 
names
““ 
=
““ 
await
““ 
_db
““ 
.
““ 
Users
““ #
.
““# $
AsNoTracking
““$ 0
(
““0 1
)
““1 2
.
”” 
Where
”” 
(
”” 
u
”” 
=>
”” 
ids
”” 
.
”” 
Contains
”” $
(
””$ %
u
””% &
.
””& '
Id
””' )
)
””) *
)
””* +
.
‘‘ 
Select
‘‘ 
(
‘‘ 
u
‘‘ 
=>
‘‘ 
new
‘‘ 
{
‘‘ 
u
‘‘  
.
‘‘  !
Id
‘‘! #
,
‘‘# $
u
‘‘% &
.
‘‘& '
FullName
‘‘' /
}
‘‘0 1
)
‘‘1 2
.
’’ 
ToDictionaryAsync
’’ 
(
’’ 
u
’’  
=>
’’! #
u
’’$ %
.
’’% &
Id
’’& (
,
’’( )
u
’’* +
=>
’’, .
u
’’/ 0
.
’’0 1
FullName
’’1 9
,
’’9 :
cancellationToken
’’; L
)
’’L M
;
’’M N
var
◊◊ 
busy
◊◊ 
=
◊◊ 
perAssignee
◊◊ 
.
ÿÿ 
Where
ÿÿ 
(
ÿÿ 
w
ÿÿ 
=>
ÿÿ 
names
ÿÿ 
.
ÿÿ 
ContainsKey
ÿÿ )
(
ÿÿ) *
w
ÿÿ* +
.
ÿÿ+ ,
UserId
ÿÿ, 2
)
ÿÿ2 3
)
ÿÿ3 4
.
ŸŸ 
Select
ŸŸ 
(
ŸŸ 
w
ŸŸ 
=>
ŸŸ 
new
ŸŸ 
WorkloadDto
ŸŸ (
(
ŸŸ( )
w
ŸŸ) *
.
ŸŸ* +
UserId
ŸŸ+ 1
,
ŸŸ1 2
names
ŸŸ3 8
[
ŸŸ8 9
w
ŸŸ9 :
.
ŸŸ: ;
UserId
ŸŸ; A
]
ŸŸA B
,
ŸŸB C
w
ŸŸD E
.
ŸŸE F
Open
ŸŸF J
,
ŸŸJ K
w
ŸŸL M
.
ŸŸM N

InProgress
ŸŸN X
,
ŸŸX Y
w
ŸŸZ [
.
ŸŸ[ \
Overdue
ŸŸ\ c
,
ŸŸc d
w
ŸŸe f
.
ŸŸf g
	Completed
ŸŸg p
)
ŸŸp q
)
ŸŸq r
.
⁄⁄ 
OrderByDescending
⁄⁄ 
(
⁄⁄ 
w
⁄⁄  
=>
⁄⁄! #
w
⁄⁄$ %
.
⁄⁄% &
Open
⁄⁄& *
)
⁄⁄* +
.
€€ 
ThenByDescending
€€ 
(
€€ 
w
€€ 
=>
€€  "
w
€€# $
.
€€$ %
Overdue
€€% ,
)
€€, -
.
‹‹ 
ThenBy
‹‹ 
(
‹‹ 
w
‹‹ 
=>
‹‹ 
w
‹‹ 
.
‹‹ 
FullName
‹‹ #
,
‹‹# $
StringComparer
‹‹% 3
.
‹‹3 4
Ordinal
‹‹4 ;
)
‹‹; <
.
›› 
Take
›› 
(
›› 
WorkloadSize
›› 
)
›› 
.
ﬁﬁ 
ToList
ﬁﬁ 
(
ﬁﬁ 
)
ﬁﬁ 
;
ﬁﬁ 
if
‡‡ 

(
‡‡ 
busy
‡‡ 
.
‡‡ 
Count
‡‡ 
<
‡‡ 
WorkloadSize
‡‡ %
)
‡‡% &
{
·· 	
var
‚‚ 
listed
‚‚ 
=
‚‚ 
busy
‚‚ 
.
‚‚ 
Select
‚‚ $
(
‚‚$ %
w
‚‚% &
=>
‚‚' )
w
‚‚* +
.
‚‚+ ,
UserId
‚‚, 2
)
‚‚2 3
.
‚‚3 4
ToList
‚‚4 :
(
‚‚: ;
)
‚‚; <
;
‚‚< =
var
„„ 
free
„„ 
=
„„ 
await
„„ 
_db
„„  
.
„„  !
Users
„„! &
.
„„& '
AsNoTracking
„„' 3
(
„„3 4
)
„„4 5
.
‰‰ 
Where
‰‰ 
(
‰‰ 
u
‰‰ 
=>
‰‰ 
!
‰‰ 
listed
‰‰ #
.
‰‰# $
Contains
‰‰$ ,
(
‰‰, -
u
‰‰- .
.
‰‰. /
Id
‰‰/ 1
)
‰‰1 2
)
‰‰2 3
.
ÂÂ 
OrderBy
ÂÂ 
(
ÂÂ 
u
ÂÂ 
=>
ÂÂ 
u
ÂÂ 
.
ÂÂ  
FullName
ÂÂ  (
)
ÂÂ( )
.
ÊÊ 
ThenBy
ÊÊ 
(
ÊÊ 
u
ÊÊ 
=>
ÊÊ 
u
ÊÊ 
.
ÊÊ 
Id
ÊÊ !
)
ÊÊ! "
.
ÁÁ 
Take
ÁÁ 
(
ÁÁ 
WorkloadSize
ÁÁ "
-
ÁÁ# $
busy
ÁÁ% )
.
ÁÁ) *
Count
ÁÁ* /
)
ÁÁ/ 0
.
ËË 
Select
ËË 
(
ËË 
u
ËË 
=>
ËË 
new
ËË  
WorkloadDto
ËË! ,
(
ËË, -
u
ËË- .
.
ËË. /
Id
ËË/ 1
,
ËË1 2
u
ËË3 4
.
ËË4 5
FullName
ËË5 =
,
ËË= >
$num
ËË? @
,
ËË@ A
$num
ËËB C
,
ËËC D
$num
ËËE F
,
ËËF G
$num
ËËH I
)
ËËI J
)
ËËJ K
.
ÈÈ 
ToListAsync
ÈÈ 
(
ÈÈ 
cancellationToken
ÈÈ .
)
ÈÈ. /
;
ÈÈ/ 0
busy
ÍÍ 
.
ÍÍ 
AddRange
ÍÍ 
(
ÍÍ 
free
ÍÍ 
)
ÍÍ 
;
ÍÍ  
}
ÎÎ 	
return
ÌÌ 
busy
ÌÌ 
;
ÌÌ 
}
ÓÓ 
private
ÒÒ 
async
ÒÒ 
Task
ÒÒ 
<
ÒÒ 
IReadOnlyList
ÒÒ $
<
ÒÒ$ %
RecentActivityDto
ÒÒ% 6
>
ÒÒ6 7
>
ÒÒ7 8!
RecentActivityAsync
ÒÒ9 L
(
ÒÒL M

IQueryable
ÒÒM W
<
ÒÒW X
TaskItem
ÒÒX `
>
ÒÒ` a
tasks
ÒÒb g
,
ÒÒg h
CancellationToken
ÒÒi z 
cancellationTokenÒÒ{ å
)ÒÒå ç
=>ÒÒé ê
await
ÚÚ 
(
ÚÚ 
from
ÚÚ 
a
ÚÚ 
in
ÚÚ 
_db
ÚÚ 
.
ÚÚ 
ActivityLogs
ÚÚ )
.
ÚÚ) *
AsNoTracking
ÚÚ* 6
(
ÚÚ6 7
)
ÚÚ7 8
join
ÛÛ 
t
ÛÛ 
in
ÛÛ 
tasks
ÛÛ 
on
ÛÛ !
a
ÛÛ" #
.
ÛÛ# $

TaskItemId
ÛÛ$ .
equals
ÛÛ/ 5
t
ÛÛ6 7
.
ÛÛ7 8
Id
ÛÛ8 :
orderby
ÙÙ 
a
ÙÙ 
.
ÙÙ 
	CreatedAt
ÙÙ "

descending
ÙÙ# -
,
ÙÙ- .
a
ÙÙ/ 0
.
ÙÙ0 1
Id
ÙÙ1 3

descending
ÙÙ4 >
select
ıı 
new
ıı 
RecentActivityDto
ıı +
(
ıı+ ,
a
ˆˆ 
.
ˆˆ 
Id
ˆˆ 
,
ˆˆ 
t
˜˜ 
.
˜˜ 
Id
˜˜ 
,
˜˜ 
t
¯¯ 
.
¯¯ 
Title
¯¯ 
,
¯¯ 
a
˘˘ 
.
˘˘ 
Action
˘˘ 
.
˘˘ 
ToString
˘˘ $
(
˘˘$ %
)
˘˘% &
,
˘˘& '
a
˙˙ 
.
˙˙ 
Details
˙˙ 
,
˙˙ 
a
˚˚ 
.
˚˚ 
User
˚˚ 
==
˚˚ 
null
˚˚ !
?
˚˚" #
null
˚˚$ (
:
˚˚) *
new
˚˚+ .
UserSummaryDto
˚˚/ =
(
˚˚= >
a
˚˚> ?
.
˚˚? @
User
˚˚@ D
.
˚˚D E
Id
˚˚E G
,
˚˚G H
a
˚˚I J
.
˚˚J K
User
˚˚K O
.
˚˚O P
FullName
˚˚P X
,
˚˚X Y
a
˚˚Z [
.
˚˚[ \
User
˚˚\ `
.
˚˚` a
Email
˚˚a f
)
˚˚f g
,
˚˚g h
a
¸¸ 
.
¸¸ 
	CreatedAt
¸¸ 
)
¸¸ 
)
¸¸  
.
˝˝ 
Take
˝˝ 
(
˝˝ 
ActivitySize
˝˝ 
)
˝˝ 
.
˛˛ 
ToListAsync
˛˛ 
(
˛˛ 
cancellationToken
˛˛ *
)
˛˛* +
;
˛˛+ ,
private
ÄÄ 
enum
ÄÄ 
	DueBucket
ÄÄ 
{
ÅÅ 
None
ÇÇ 
,
ÇÇ 
Overdue
ÉÉ 
,
ÉÉ 
Today
ÑÑ 
,
ÑÑ 
ThisWeek
ÖÖ 
,
ÖÖ 
Later
ÜÜ 
,
ÜÜ 
}
áá 
}àà §j
d/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Services/CategoryService.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Services %
;% &
public

 
	interface

 
ICategoryService

 !
{ 
Task 
< 	
IReadOnlyList	 
< 
CategoryDto "
>" #
># $
GetAllAsync% 0
(0 1
CancellationToken1 B
cancellationTokenC T
=U V
defaultW ^
)^ _
;_ `
Task 
< 	
CategoryDto	 
> 
CreateAsync !
(! "
SaveCategoryRequest" 5
request6 =
,= >
CancellationToken? P
cancellationTokenQ b
=c d
defaulte l
)l m
;m n
Task 
< 	
CategoryDto	 
> 
UpdateAsync !
(! "
int" %
id& (
,( )
SaveCategoryRequest* =
request> E
,E F
CancellationTokenG X
cancellationTokenY j
=k l
defaultm t
)t u
;u v
Task 
DeleteAsync	 
( 
int 
id 
, 
CancellationToken .
cancellationToken/ @
=A B
defaultC J
)J K
;K L
} 
public 
sealed 
class 
CategoryService #
:$ %
ICategoryService& 6
{ 
private 
readonly 
AppDbContext !
_db" %
;% &
private 
readonly 
ILogger 
< 
CategoryService ,
>, -
_logger. 5
;5 6
public 

CategoryService 
( 
AppDbContext '
db( *
,* +
ILogger, 3
<3 4
CategoryService4 C
>C D
loggerE K
)K L
{ 
_db 
= 
db 
?? 
throw 
new !
ArgumentNullException 3
(3 4
nameof4 :
(: ;
db; =
)= >
)> ?
;? @
_logger 
= 
logger 
?? 
throw !
new" %!
ArgumentNullException& ;
(; <
nameof< B
(B C
loggerC I
)I J
)J K
;K L
} 
public!! 

async!! 
Task!! 
<!! 
IReadOnlyList!! #
<!!# $
CategoryDto!!$ /
>!!/ 0
>!!0 1
GetAllAsync!!2 =
(!!= >
CancellationToken!!> O
cancellationToken!!P a
=!!b c
default!!d k
)!!k l
=>!!m o
await"" 
_db"" 
."" 

Categories"" 
.## 
AsNoTracking## 
(## 
)## 
.$$ 
OrderBy$$ 
($$ 
c$$ 
=>$$ 
c$$ 
.$$ 
Name$$  
)$$  !
.%% 
Select%% 
(%% 
c%% 
=>%% 
new%% 
CategoryDto%% (
(%%( )
c%%) *
.%%* +
Id%%+ -
,%%- .
c%%/ 0
.%%0 1
Name%%1 5
,%%5 6
c%%7 8
.%%8 9
Description%%9 D
)%%D E
)%%E F
.&& 
ToListAsync&& 
(&& 
cancellationToken&& *
)&&* +
;&&+ ,
public(( 

async(( 
Task(( 
<(( 
CategoryDto(( !
>((! "
CreateAsync((# .
(((. /
SaveCategoryRequest((/ B
request((C J
,((J K
CancellationToken((L ]
cancellationToken((^ o
=((p q
default((r y
)((y z
{)) !
ArgumentNullException** 
.** 
ThrowIfNull** )
(**) *
request*** 1
)**1 2
;**2 3
var,, 
name,, 
=,, 
	ValidName,, 
(,, 
request,, $
.,,$ %
Name,,% )
),,) *
;,,* +
await-- !
EnsureNameIsFreeAsync-- #
(--# $
name--$ (
,--( )
exceptId--* 2
:--2 3
null--4 8
,--8 9
cancellationToken--: K
)--K L
;--L M
var// 
category// 
=// 
new// 
Category// #
{//$ %
Name//& *
=//+ ,
name//- 1
,//1 2
Description//3 >
=//? @
	Normalize//A J
(//J K
request//K R
.//R S
Description//S ^
)//^ _
}//` a
;//a b
_db00 
.00 

Categories00 
.00 
Add00 
(00 
category00 #
)00# $
;00$ %
await11 
	SaveAsync11 
(11 
cancellationToken11 )
)11) *
;11* +
_logger33 
.33 
CategoryChanged33 
(33  
category33  (
.33( )
Id33) +
,33+ ,
$str33- 6
)336 7
;337 8
return44 
ToDto44 
(44 
category44 
)44 
;44 
}55 
public77 

async77 
Task77 
<77 
CategoryDto77 !
>77! "
UpdateAsync77# .
(77. /
int77/ 2
id773 5
,775 6
SaveCategoryRequest777 J
request77K R
,77R S
CancellationToken77T e
cancellationToken77f w
=77x y
default	77z Å
)
77Å Ç
{88 !
ArgumentNullException99 
.99 
ThrowIfNull99 )
(99) *
request99* 1
)991 2
;992 3
var;; 
category;; 
=;; 
await;; 
	FindAsync;; &
(;;& '
id;;' )
,;;) *
cancellationToken;;+ <
);;< =
;;;= >
var<< 
name<< 
=<< 
	ValidName<< 
(<< 
request<< $
.<<$ %
Name<<% )
)<<) *
;<<* +
await== !
EnsureNameIsFreeAsync== #
(==# $
name==$ (
,==( )
exceptId==* 2
:==2 3
id==4 6
,==6 7
cancellationToken==8 I
)==I J
;==J K
category?? 
.?? 
Name?? 
=?? 
name?? 
;?? 
category@@ 
.@@ 
Description@@ 
=@@ 
	Normalize@@ (
(@@( )
request@@) 0
.@@0 1
Description@@1 <
)@@< =
;@@= >
awaitAA 
	SaveAsyncAA 
(AA 
cancellationTokenAA )
)AA) *
;AA* +
_loggerCC 
.CC 
CategoryChangedCC 
(CC  
categoryCC  (
.CC( )
IdCC) +
,CC+ ,
$strCC- 6
)CC6 7
;CC7 8
returnDD 
ToDtoDD 
(DD 
categoryDD 
)DD 
;DD 
}EE 
publicGG 

asyncGG 
TaskGG 
DeleteAsyncGG !
(GG! "
intGG" %
idGG& (
,GG( )
CancellationTokenGG* ;
cancellationTokenGG< M
=GGN O
defaultGGP W
)GGW X
{HH 
varII 
categoryII 
=II 
awaitII 
	FindAsyncII &
(II& '
idII' )
,II) *
cancellationTokenII+ <
)II< =
;II= >
_dbJJ 
.JJ 

CategoriesJJ 
.JJ 
RemoveJJ 
(JJ 
categoryJJ &
)JJ& '
;JJ' (
awaitKK 
_dbKK 
.KK 
SaveChangesAsyncKK "
(KK" #
cancellationTokenKK# 4
)KK4 5
;KK5 6
_loggerMM 
.MM 
CategoryChangedMM 
(MM  
categoryMM  (
.MM( )
IdMM) +
,MM+ ,
$strMM- 6
)MM6 7
;MM7 8
}NN 
privatePP 
asyncPP 
TaskPP 
<PP 
CategoryPP 
>PP  
	FindAsyncPP! *
(PP* +
intPP+ .
idPP/ 1
,PP1 2
CancellationTokenPP3 D
cancellationTokenPPE V
)PPV W
=>PPX Z
awaitQQ 
_dbQQ 
.QQ 

CategoriesQQ 
.QQ  
SingleOrDefaultAsyncQQ 1
(QQ1 2
cQQ2 3
=>QQ4 6
cQQ7 8
.QQ8 9
IdQQ9 ;
==QQ< >
idQQ? A
,QQA B
cancellationTokenQQC T
)QQT U
??RR 

throwRR 
newRR 
NotFoundExceptionRR &
(RR& '
$"RR' )
$strRR) 2
{RR2 3
idRR3 5
}RR5 6
$strRR6 E
"RRE F
)RRF G
;RRG H
privateTT 
asyncTT 
TaskTT !
EnsureNameIsFreeAsyncTT ,
(TT, -
stringTT- 3
nameTT4 8
,TT8 9
intTT: =
?TT= >
exceptIdTT? G
,TTG H
CancellationTokenTTI Z
cancellationTokenTT[ l
)TTl m
{UU 
varVV 
loweredVV 
=VV 
nameVV 
.VV 
ToLowerInvariantVV +
(VV+ ,
)VV, -
;VV- .
ifXX 

(XX 
awaitXX 
_dbXX 
.XX 

CategoriesXX  
.XX  !
AnyAsyncXX! )
(XX) *
cXX* +
=>XX, .
cXX/ 0
.XX0 1
IdXX1 3
!=XX4 6
exceptIdXX7 ?
&&XX@ B
cXXC D
.XXD E
NameXXE I
.XXI J
ToLowerXXJ Q
(XXQ R
)XXR S
==XXT V
loweredXXW ^
,XX^ _
cancellationTokenXX` q
)XXq r
)XXr s
{ZZ 	
throw[[ 
new[[ 
ConflictException[[ '
([[' (
$"[[( *
$str[[* <
{[[< =
name[[= A
}[[A B
$str[[B S
"[[S T
)[[T U
;[[U V
}\\ 	
}]] 
private__ 
async__ 
Task__ 
	SaveAsync__  
(__  !
CancellationToken__! 2
cancellationToken__3 D
)__D E
{`` 
tryaa 
{bb 	
awaitcc 
_dbcc 
.cc 
SaveChangesAsynccc &
(cc& '
cancellationTokencc' 8
)cc8 9
;cc9 :
}dd 	
catchee 
(ee 
DbUpdateExceptionee  
exee! #
)ee# $
whenee% )
(ee* +
AuthServiceee+ 6
.ee6 7'
IsUniqueConstraintViolationee7 R
(eeR S
exeeS U
)eeU V
)eeV W
{ff 	
throwgg 
newgg 
ConflictExceptiongg '
(gg' (
$strgg( S
)ggS T
;ggT U
}hh 	
}ii 
privatell 
staticll 
stringll 
	ValidNamell #
(ll# $
stringll$ *
?ll* +
valuell, 1
)ll1 2
{mm 
varnn 
namenn 
=nn 
valuenn 
?nn 
.nn 
Trimnn 
(nn 
)nn  
??nn! #
stringnn$ *
.nn* +
Emptynn+ 0
;nn0 1
ifoo 

(oo 
nameoo 
.oo 
Lengthoo 
isoo 
<oo 
SaveCategoryRequestoo 0
.oo0 1
NameMinLengthoo1 >
oroo? A
>ooB C
SaveCategoryRequestooD W
.ooW X
NameMaxLengthooX e
)ooe f
{pp 	
throwqq 
newqq 
BadRequestExceptionqq )
(qq) *
$"rr 
$strrr 0
{rr0 1
SaveCategoryRequestrr1 D
.rrD E
NameMinLengthrrE R
}rrR S
$strrrS X
{rrX Y
SaveCategoryRequestrrY l
.rrl m
NameMaxLengthrrm z
}rrz {
$str	rr{ á
"
rrá à
)
rrà â
;
rrâ ä
}ss 	
returnuu 
nameuu 
;uu 
}vv 
privatexx 
staticxx 
stringxx 
?xx 
	Normalizexx $
(xx$ %
stringxx% +
?xx+ ,
valuexx- 2
)xx2 3
=>xx4 6
stringxx7 =
.xx= >
IsNullOrWhiteSpacexx> P
(xxP Q
valuexxQ V
)xxV W
?xxX Y
nullxxZ ^
:xx_ `
valuexxa f
.xxf g
Trimxxg k
(xxk l
)xxl m
;xxm n
privatezz 
staticzz 
CategoryDtozz 
ToDtozz $
(zz$ %
Categoryzz% -
czz. /
)zz/ 0
=>zz1 3
newzz4 7
(zz7 8
czz8 9
.zz9 :
Idzz: <
,zz< =
czz> ?
.zz? @
Namezz@ D
,zzD E
czzF G
.zzG H
DescriptionzzH S
)zzS T
;zzT U
}{{ ŒL
`/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Services/AuthService.cs
	namespace

 	
TaskManagement


 
.

 
Api

 
.

 
Services

 %
;

% &
public 
	interface 
IAuthService 
{ 
Task 
< 	
AuthResponse	 
> 
RegisterAsync $
($ %
RegisterRequest% 4
request5 <
,< =
CancellationToken> O
cancellationTokenP a
=b c
defaultd k
)k l
;l m
Task 
< 	
AuthResponse	 
> 

LoginAsync !
(! "
LoginRequest" .
request/ 6
,6 7
CancellationToken8 I
cancellationTokenJ [
=\ ]
default^ e
)e f
;f g
} 
public 
sealed 
class 
AuthService 
:  !
IAuthService" .
{ 
private 
const 
string %
InvalidCredentialsMessage 2
=3 4
$str5 Q
;Q R
private 
const 
string !
DuplicateEmailMessage .
=/ 0
$str1 ]
;] ^
private 
readonly 
AppDbContext !
_db" %
;% &
private 
readonly 
IPasswordHasher $
_passwordHasher% 4
;4 5
private 
readonly 
ITokenService "
_tokenService# 0
;0 1
private 
readonly 
ILogger 
< 
AuthService (
>( )
_logger* 1
;1 2
public 

AuthService 
( 
AppDbContext 
db 
, 
IPasswordHasher 
passwordHasher &
,& '
ITokenService   
tokenService   "
,  " #
ILogger!! 
<!! 
AuthService!! 
>!! 
logger!! #
)!!# $
{"" 
_db## 
=## 
db## 
??## 
throw## 
new## !
ArgumentNullException## 3
(##3 4
nameof##4 :
(##: ;
db##; =
)##= >
)##> ?
;##? @
_passwordHasher$$ 
=$$ 
passwordHasher$$ (
??$$) +
throw$$, 1
new$$2 5!
ArgumentNullException$$6 K
($$K L
nameof$$L R
($$R S
passwordHasher$$S a
)$$a b
)$$b c
;$$c d
_tokenService%% 
=%% 
tokenService%% $
??%%% '
throw%%( -
new%%. 1!
ArgumentNullException%%2 G
(%%G H
nameof%%H N
(%%N O
tokenService%%O [
)%%[ \
)%%\ ]
;%%] ^
_logger&& 
=&& 
logger&& 
??&& 
throw&& !
new&&" %!
ArgumentNullException&&& ;
(&&; <
nameof&&< B
(&&B C
logger&&C I
)&&I J
)&&J K
;&&K L
}'' 
public)) 

async)) 
Task)) 
<)) 
AuthResponse)) "
>))" #
RegisterAsync))$ 1
())1 2
RegisterRequest))2 A
request))B I
,))I J
CancellationToken))K \
cancellationToken))] n
=))o p
default))q x
)))x y
{** !
ArgumentNullException++ 
.++ 
ThrowIfNull++ )
(++) *
request++* 1
)++1 2
;++2 3
var-- 
email-- 
=-- 
NormalizeEmail-- "
(--" #
request--# *
.--* +
Email--+ 0
)--0 1
;--1 2
if// 

(// 
await// 
_db// 
.// 
Users// 
.// 
AnyAsync// $
(//$ %
u//% &
=>//' )
u//* +
.//+ ,
Email//, 1
==//2 4
email//5 :
,//: ;
cancellationToken//< M
)//M N
)//N O
{00 	
throw11 
new11 
ConflictException11 '
(11' (!
DuplicateEmailMessage11( =
)11= >
;11> ?
}22 	
var55 
user55 
=55 
new55 
User55 
{66 	
FullName77 
=77 
request77 
.77 
FullName77 '
.77' (
Trim77( ,
(77, -
)77- .
,77. /
Email88 
=88 
email88 
,88 
PasswordHash99 
=99 
_passwordHasher99 *
.99* +
Hash99+ /
(99/ 0
request990 7
.997 8
Password998 @
)99@ A
,99A B
Role:: 
=:: 
UserRole:: 
.:: 
User::  
,::  !
};; 	
;;;	 

_db== 
.== 
Users== 
.== 
Add== 
(== 
user== 
)== 
;== 
try?? 
{@@ 	
awaitAA 
_dbAA 
.AA 
SaveChangesAsyncAA &
(AA& '
cancellationTokenAA' 8
)AA8 9
;AA9 :
}BB 	
catchCC 
(CC 
DbUpdateExceptionCC  
exCC! #
)CC# $
whenCC% )
(CC* +'
IsUniqueConstraintViolationCC+ F
(CCF G
exCCG I
)CCI J
)CCJ K
{DD 	
throwGG 
newGG 
ConflictExceptionGG '
(GG' (!
DuplicateEmailMessageGG( =
)GG= >
;GG> ?
}HH 	
_loggerJJ 
.JJ 
UserRegisteredJJ 
(JJ 
userJJ #
.JJ# $
IdJJ$ &
)JJ& '
;JJ' (
returnLL 
CreateResponseLL 
(LL 
userLL "
)LL" #
;LL# $
}MM 
publicOO 

asyncOO 
TaskOO 
<OO 
AuthResponseOO "
>OO" #

LoginAsyncOO$ .
(OO. /
LoginRequestOO/ ;
requestOO< C
,OOC D
CancellationTokenOOE V
cancellationTokenOOW h
=OOi j
defaultOOk r
)OOr s
{PP !
ArgumentNullExceptionQQ 
.QQ 
ThrowIfNullQQ )
(QQ) *
requestQQ* 1
)QQ1 2
;QQ2 3
varSS 
emailSS 
=SS 
NormalizeEmailSS "
(SS" #
requestSS# *
.SS* +
EmailSS+ 0
)SS0 1
;SS1 2
varTT 
userTT 
=TT 
awaitTT 
_dbTT 
.TT 
UsersTT "
.TT" # 
SingleOrDefaultAsyncTT# 7
(TT7 8
uTT8 9
=>TT: <
uTT= >
.TT> ?
EmailTT? D
==TTE G
emailTTH M
,TTM N
cancellationTokenTTO `
)TT` a
;TTa b
ifWW 

(WW 
userWW 
isWW 
nullWW 
||WW 
!WW 
_passwordHasherWW ,
.WW, -
VerifyWW- 3
(WW3 4
requestWW4 ;
.WW; <
PasswordWW< D
,WWD E
userWWF J
.WWJ K
PasswordHashWWK W
)WWW X
)WWX Y
{XX 	
_loggerYY 
.YY 
LoginFailedYY 
(YY  
)YY  !
;YY! "
throwZZ 
newZZ !
UnauthorizedExceptionZZ +
(ZZ+ ,%
InvalidCredentialsMessageZZ, E
)ZZE F
;ZZF G
}[[ 	
_logger]] 
.]] 
UserLoggedIn]] 
(]] 
user]] !
.]]! "
Id]]" $
)]]$ %
;]]% &
return__ 
CreateResponse__ 
(__ 
user__ "
)__" #
;__# $
}`` 
internalcc 
staticcc 
boolcc '
IsUniqueConstraintViolationcc 4
(cc4 5
DbUpdateExceptioncc5 F
	exceptionccG P
)ccP Q
=>ccR T
	exceptiondd 
?dd 
.dd 
InnerExceptiondd !
isdd" $
SqlExceptiondd% 1
{dd2 3
Numberdd4 :
:dd: ;
$numdd< @
orddA C
$numddD H
}ddI J
;ddJ K
internalff 
staticff 
stringff 
NormalizeEmailff )
(ff) *
stringff* 0
emailff1 6
)ff6 7
=>ff8 :
(gg 	
emailgg	 
??gg 
stringgg 
.gg 
Emptygg 
)gg 
.gg  
Trimgg  $
(gg$ %
)gg% &
.gg& '
ToLowerInvariantgg' 7
(gg7 8
)gg8 9
;gg9 :
privateii 
AuthResponseii 
CreateResponseii '
(ii' (
Userii( ,
userii- 1
)ii1 2
{jj 
varkk 
(kk 
tokenkk 
,kk 
	expiresAtkk 
)kk 
=kk  
_tokenServicekk! .
.kk. /
CreateTokenkk/ :
(kk: ;
userkk; ?
)kk? @
;kk@ A
returnll 
newll 
AuthResponsell 
(ll  
tokenll  %
,ll% &
	expiresAtll' 0
,ll0 1
UserDtoll2 9
.ll9 :

FromEntityll: D
(llD E
userllE I
)llI J
)llJ K
;llK L
}mm 
}nn Í
m/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Security/TokenRevocationValidator.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Security %
;% &
public 
static 
class $
TokenRevocationValidator ,
{ 
public 

static 
async 
Task 
< 
bool !
>! ""
IsTokenStillValidAsync# 9
(9 :
ClaimsPrincipal 
	principal !
,! "
AppDbContext 
db 
, 
CancellationToken 
cancellationToken +
=, -
default. 5
)5 6
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
	principal* 3
)3 4
;4 5!
ArgumentNullException 
. 
ThrowIfNull )
() *
db* ,
), -
;- .
if 

( 
! 
int 
. 
TryParse 
( 
	principal #
.# $
FindFirstValue$ 2
(2 3
AuthClaimTypes3 A
.A B
UserIdB H
)H I
,I J
NumberStylesK W
.W X
IntegerX _
,_ `
CultureInfoa l
.l m
InvariantCulturem }
,} ~
out	 Ç
var
É Ü
userId
á ç
)
ç é
|| 
! 
int 
. 
TryParse 
( 
	principal &
.& '
FindFirstValue' 5
(5 6
AuthClaimTypes6 D
.D E
TokenVersionE Q
)Q R
,R S
NumberStylesT `
.` a
Integera h
,h i
CultureInfoj u
.u v
InvariantCulture	v Ü
,
Ü á
out
à ã
var
å è
tokenVersion
ê ú
)
ú ù
)
ù û
{ 	
return 
false 
; 
} 	
var 
user 
= 
await 
db 
. 
Users !
. 
AsNoTracking 
( 
) 
.   
Where   
(   
u   
=>   
u   
.   
Id   
==   
userId    &
)  & '
.!! 
Select!! 
(!! 
u!! 
=>!! 
new!! 
{!! 
u!!  
.!!  !
TokenVersion!!! -
,!!- .
u!!/ 0
.!!0 1
Role!!1 5
}!!6 7
)!!7 8
.""  
SingleOrDefaultAsync"" !
(""! "
cancellationToken""" 3
)""3 4
;""4 5
return$$ 
user$$ 
is$$ 
not$$ 
null$$ 
&&%% 
user%% 
.%% 
TokenVersion%%  
==%%! #
tokenVersion%%$ 0
&&&& 
string&& 
.&& 
Equals&& 
(&& 
user&& !
.&&! "
Role&&" &
.&&& '
ToString&&' /
(&&/ 0
)&&0 1
,&&1 2
	principal&&3 <
.&&< =
FindFirstValue&&= K
(&&K L
AuthClaimTypes&&L Z
.&&Z [
Role&&[ _
)&&_ `
,&&` a
StringComparison&&b r
.&&r s
Ordinal&&s z
)&&z {
;&&{ |
}'' 
}(( ﬁ
a/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Security/ICurrentUser.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Security %
;% &
public		 
	interface		 
ICurrentUser		 
{

 
int 
UserId 
{ 
get 
; 
} 
bool 
IsAdmin	 
{ 
get 
; 
} 
} 
public 
sealed 
class 
HttpCurrentUser #
:$ %
ICurrentUser& 2
{ 
private 
readonly  
IHttpContextAccessor ) 
_httpContextAccessor* >
;> ?
public 

HttpCurrentUser 
(  
IHttpContextAccessor /
httpContextAccessor0 C
)C D
{  
_httpContextAccessor 
= 
httpContextAccessor 2
??3 5
throw6 ;
new< ?!
ArgumentNullException@ U
(U V
nameofV \
(\ ]
httpContextAccessor] p
)p q
)q r
;r s
} 
public 

int 
UserId 
=> 
	Principal "
." #
	GetUserId# ,
(, -
)- .
;. /
public 

bool 
IsAdmin 
=> 
	Principal $
.$ %
IsInRole% -
(- .$
AuthenticationExtensions. F
.F G
	AdminRoleG P
)P Q
;Q R
private!! 
System!! 
.!! 
Security!! 
.!! 
Claims!! "
.!!" #
ClaimsPrincipal!!# 2
	Principal!!3 <
=>!!= ? 
_httpContextAccessor"" 
."" 
HttpContext"" (
?""( )
."") *
User""* .
is""/ 1
{""2 3
Identity""4 <
.""< =
IsAuthenticated""= L
:""L M
true""N R
}""S T
user""U Y
?## 
user## 
:$$ 
throw$$ 
new$$ !
UnauthorizedException$$ -
($$- .
$str$$. K
)$$K L
;$$L M
}%% 
internal(( 
static((	 
class(( 
Display(( 
{)) 
public** 

static** 
string** 
Date** 
(** 
DateTime** &
?**& '
value**( -
)**- .
=>**/ 1
value++ 
?++ 
.++ 
ToString++ 
(++ 
$str++ $
,++$ %
CultureInfo++& 1
.++1 2
InvariantCulture++2 B
)++B C
??++D F
$str++G M
;++M N
public.. 

static.. 
string.. 
Status.. 
(..  
TaskItemStatus..  .
status../ 5
)..5 6
=>..7 9
status..: @
switch..A G
{// 
TaskItemStatus00 
.00 

InProgress00 !
=>00" $
$str00% 2
,002 3
_11 	
=>11
 
status11 
.11 
ToString11 
(11 
)11 
,11 
}22 
;22 
}33 †"
a/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Realtime/TaskNotifier.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Realtime %
;% &
public 
enum 
TaskChangeKind 
{ 
Created 
, 
Updated		 
,		 
Deleted

 
,

 
} 
public 
sealed 
record 
TaskChangedMessage '
(' (
int( +
TaskId, 2
,2 3
TaskChangeKind4 B
KindC G
)G H
;H I
public 
	interface 
ITaskNotifier 
{ 
Task 
TaskChangedAsync	 
( 
int 
taskId $
,$ %
TaskChangeKind& 4
kind5 9
,9 :
IEnumerable; F
<F G
intG J
?J K
>K L
userIdsM T
)T U
;U V
} 
public 
sealed 
class 
SignalRTaskNotifier '
:( )
ITaskNotifier* 7
{ 
private 
readonly 
IHubContext  
<  !
TaskHub! (
>( )
_hub* .
;. /
private 
readonly 
ILogger 
< 
SignalRTaskNotifier 0
>0 1
_logger2 9
;9 :
public   

SignalRTaskNotifier   
(   
IHubContext   *
<  * +
TaskHub  + 2
>  2 3
hub  4 7
,  7 8
ILogger  9 @
<  @ A
SignalRTaskNotifier  A T
>  T U
logger  V \
)  \ ]
{!! 
_hub"" 
="" 
hub"" 
??"" 
throw"" 
new"" !
ArgumentNullException""  5
(""5 6
nameof""6 <
(""< =
hub""= @
)""@ A
)""A B
;""B C
_logger## 
=## 
logger## 
??## 
throw## !
new##" %!
ArgumentNullException##& ;
(##; <
nameof##< B
(##B C
logger##C I
)##I J
)##J K
;##K L
}$$ 
public&& 

async&& 
Task&& 
TaskChangedAsync&& &
(&&& '
int&&' *
taskId&&+ 1
,&&1 2
TaskChangeKind&&3 A
kind&&B F
,&&F G
IEnumerable&&H S
<&&S T
int&&T W
?&&W X
>&&X Y
userIds&&Z a
)&&a b
{'' !
ArgumentNullException(( 
.(( 
ThrowIfNull(( )
((() *
userIds((* 1
)((1 2
;((2 3
var** 
groups** 
=** 
userIds** 
.++ 
OfType++ 
<++ 
int++ 
>++ 
(++ 
)++ 
.,, 
Distinct,, 
(,, 
),, 
.-- 
Select-- 
(-- 
TaskHub-- 
.-- 
	UserGroup-- %
)--% &
... 
Append.. 
(.. 
TaskHub.. 
... 
AdminsGroup.. '
)..' (
.// 
ToList// 
(// 
)// 
;// 
try11 
{22 	
await44 
_hub44 
.44 
Clients44 
.44 
Groups44 %
(44% &
groups44& ,
)44, -
.44- .
	SendAsync44. 7
(447 8
TaskHub448 ?
.44? @
TaskChangedMethod44@ Q
,44Q R
new44S V
TaskChangedMessage44W i
(44i j
taskId44j p
,44p q
kind44r v
)44v w
)44w x
;44x y
}55 	
catch66 
(66 
	Exception66 
ex66 
)66 
when66 !
(66" #
ex66# %
is66& (
not66) , 
OutOfMemoryException66- A
)66A B
{77 	
_logger88 
.88  
RealtimeNotifyFailed88 (
(88( )
ex88) +
,88+ ,
taskId88- 3
)883 4
;884 5
}99 	
}:: 
};; Õ$
\/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Realtime/TaskHub.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Realtime %
;% &
[ 
	Authorize 

]
 
public 
sealed 
class 
TaskHub 
: 
Hub !
{ 
public 

const 
string 
Path 
= 
$str ,
;, -
public 

const 
string 
TaskChangedMethod )
=* +
$str, 9
;9 :
public 

const 
string 
AdminsGroup #
=$ %
$str& .
;. /
private 
readonly  
IRealtimeConnections )
_connections* 6
;6 7
private 
readonly 
ILogger 
< 
TaskHub $
>$ %
_logger& -
;- .
public 

TaskHub 
(  
IRealtimeConnections '
connections( 3
,3 4
ILogger5 <
<< =
TaskHub= D
>D E
loggerF L
)L M
{ 
_connections 
= 
connections "
??# %
throw& +
new, /!
ArgumentNullException0 E
(E F
nameofF L
(L M
connectionsM X
)X Y
)Y Z
;Z [
_logger 
= 
logger 
?? 
throw !
new" %!
ArgumentNullException& ;
(; <
nameof< B
(B C
loggerC I
)I J
)J K
;K L
} 
public 

static 
string 
	UserGroup "
(" #
int# &
userId' -
)- .
=>/ 1
FormattableString2 C
.C D
	InvariantD M
(M N
$"N P
$strP U
{U V
userIdV \
}\ ]
"] ^
)^ _
;_ `
public   

override   
async   
Task   
OnConnectedAsync   /
(  / 0
)  0 1
{!! 
var"" 
user"" 
="" 
Context"" 
."" 
User"" 
??""  "
throw""# (
new"") ,
HubException""- 9
(""9 :
$str"": W
)""W X
;""X Y
var## 
userId## 
=## 
user## 
.## 
	GetUserId## #
(### $
)##$ %
;##% &
_connections%% 
.%% 
Add%% 
(%% 
Context%%  
,%%  !
userId%%" (
)%%( )
;%%) *
await&& 
Groups&& 
.&& 
AddToGroupAsync&& $
(&&$ %
Context&&% ,
.&&, -
ConnectionId&&- 9
,&&9 :
	UserGroup&&; D
(&&D E
userId&&E K
)&&K L
,&&L M
Context&&N U
.&&U V
ConnectionAborted&&V g
)&&g h
;&&h i
if'' 

('' 
user'' 
.'' 
IsInRole'' 
('' $
AuthenticationExtensions'' 2
.''2 3
	AdminRole''3 <
)''< =
)''= >
{(( 	
await)) 
Groups)) 
.)) 
AddToGroupAsync)) (
())( )
Context))) 0
.))0 1
ConnectionId))1 =
,))= >
AdminsGroup))? J
,))J K
Context))L S
.))S T
ConnectionAborted))T e
)))e f
;))f g
}** 	
_logger,, 
.,, 
RealtimeConnected,, !
(,,! "
userId,," (
),,( )
;,,) *
await-- 
base-- 
.-- 
OnConnectedAsync-- #
(--# $
)--$ %
;--% &
}.. 
public00 

override00 
Task00 
OnDisconnectedAsync00 ,
(00, -
	Exception00- 6
?006 7
	exception008 A
)00A B
{11 
_connections33 
.33 
Remove33 
(33 
Context33 #
.33# $
ConnectionId33$ 0
)330 1
;331 2
return44 
base44 
.44 
OnDisconnectedAsync44 '
(44' (
	exception44( 1
)441 2
;442 3
}55 
}66 ¸
g/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Realtime/RealtimeExtensions.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Realtime %
;% &
public 
static 
class 
RealtimeExtensions &
{ 
public		 

static		 
IServiceCollection		 $
AddRealtime		% 0
(		0 1
this		1 5
IServiceCollection		6 H
services		I Q
)		Q R
{

 !
ArgumentNullException 
. 
ThrowIfNull )
() *
services* 2
)2 3
;3 4
services 
. 

AddSignalR 
( 
options #
=>$ &
{ 	
options 
. %
MaximumReceiveMessageSize -
=. /
$num0 4
;4 5
options 
.  
EnableDetailedErrors (
=) *
false+ 0
;0 1
} 	
)	 

.
 
AddJsonProtocol 
( 
options "
=># %
options& -
.- .$
PayloadSerializerOptions. F
.F G

ConvertersG Q
.Q R
AddR U
(U V
newV Y#
JsonStringEnumConverterZ q
(q r
)r s
)s t
)t u
;u v
services 
. 
AddSingleton 
<  
IRealtimeConnections 2
,2 3
RealtimeConnections4 G
>G H
(H I
)I J
;J K
services 
. 
AddSingleton 
< 
ITaskNotifier +
,+ ,
SignalRTaskNotifier- @
>@ A
(A B
)B C
;C D
return 
services 
; 
} 
public 

static &
IEndpointConventionBuilder ,
MapRealtime- 8
(8 9
this9 =!
IEndpointRouteBuilder> S
	endpointsT ]
)] ^
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
	endpoints* 3
)3 4
;4 5
return 
	endpoints 
. 
MapHub 
<  
TaskHub  '
>' (
(( )
TaskHub) 0
.0 1
Path1 5
,5 6
options7 >
=>? A
{ 	
options"" 
."" 

Transports"" 
=""  
HttpTransportType""! 2
.""2 3

WebSockets""3 =
|""> ?
HttpTransportType""@ Q
.""Q R
LongPolling""R ]
;""] ^
options$$ 
.$$ +
CloseOnAuthenticationExpiration$$ 3
=$$4 5
true$$6 :
;$$: ;
}%% 	
)%%	 

;%%
 
}&& 
}'' Á!
h/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Realtime/RealtimeConnections.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Realtime %
;% &
public 
	interface  
IRealtimeConnections %
{ 
void 
Add	 
( 
HubCallerContext 

connection (
,( )
int* -
userId. 4
)4 5
;5 6
void 
Remove	 
( 
string 
connectionId #
)# $
;$ %
int 
CloseAll 
( 
int 
userId 
) 
; 
} 
public 
sealed 
class 
RealtimeConnections '
:( ) 
IRealtimeConnections* >
{ 
private 
readonly  
ConcurrentDictionary )
<) *
string* 0
,0 1
(2 3
int3 6
UserId7 =
,= >
HubCallerContext? O
ContextP W
)W X
>X Y
_connectionsZ f
=g h
newi l
(l m
StringComparerm {
.{ |
Ordinal	| É
)
É Ñ
;
Ñ Ö
private 
readonly 
ILogger 
< 
RealtimeConnections 0
>0 1
_logger2 9
;9 :
public 

RealtimeConnections 
( 
ILogger &
<& '
RealtimeConnections' :
>: ;
logger< B
)B C
{ 
_logger   
=   
logger   
??   
throw   !
new  " %!
ArgumentNullException  & ;
(  ; <
nameof  < B
(  B C
logger  C I
)  I J
)  J K
;  K L
}!! 
public## 

void## 
Add## 
(## 
HubCallerContext## $

connection##% /
,##/ 0
int##1 4
userId##5 ;
)##; <
{$$ !
ArgumentNullException%% 
.%% 
ThrowIfNull%% )
(%%) *

connection%%* 4
)%%4 5
;%%5 6
_connections&& 
[&& 

connection&& 
.&&  
ConnectionId&&  ,
]&&, -
=&&. /
(&&0 1
userId&&1 7
,&&7 8

connection&&9 C
)&&C D
;&&D E
}'' 
public)) 

void)) 
Remove)) 
()) 
string)) 
connectionId)) *
)))* +
=>)), .
_connections))/ ;
.)); <
	TryRemove))< E
())E F
connectionId))F R
,))R S
out))T W
_))X Y
)))Y Z
;))Z [
public++ 

int++ 
CloseAll++ 
(++ 
int++ 
userId++ "
)++" #
{,, 
var-- 
closed-- 
=-- 
$num-- 
;-- 
foreach.. 
(.. 
var.. 
(.. 
connectionId.. "
,.." #
entry..$ )
)..) *
in..+ -
_connections... :
)..: ;
{// 	
if00 
(00 
entry00 
.00 
UserId00 
==00 
userId00  &
&&00' )
_connections00* 6
.006 7
	TryRemove007 @
(00@ A
connectionId00A M
,00M N
out00O R
_00S T
)00T U
)00U V
{11 
entry22 
.22 
Context22 
.22 
Abort22 #
(22# $
)22$ %
;22% &
closed33 
++33 
;33 
}44 
}55 	
if77 

(77 
closed77 
>77 
$num77 
)77 
{88 	
_logger99 
.99 %
RealtimeConnectionsClosed99 -
(99- .
userId99. 4
,994 5
closed996 <
)99< =
;99= >
}:: 	
return<< 
closed<< 
;<< 
}== 
}>> ßz
S/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Program.cs
Log 
. 
Logger 

= 
new 
LoggerConfiguration $
($ %
)% &
. 
WriteTo 
. 
Console 
( 
formatProvider #
:# $
CultureInfo% 0
.0 1
InvariantCulture1 A
)A B
. !
CreateBootstrapLogger 
( 
) 
; 
try 
{ 
var 
builder 
= 
WebApplication  
.  !
CreateBuilder! .
(. /
args/ 3
)3 4
;4 5
builder 
. 
WebHost 
. 
ConfigureKestrel $
($ %
options% ,
=>- /
options0 7
.7 8
AddServerHeader8 G
=H I
falseJ O
)O P
;P Q
builder 
. 
Host 
. 

UseSerilog 
( 
( 
context $
,$ %
services& .
,. /
configuration0 =
)= >
=>? A
configurationB O
.   	
ReadFrom  	 
.   
Configuration   
(    
context    '
.  ' (
Configuration  ( 5
)  5 6
.!! 	
ReadFrom!!	 
.!! 
Services!! 
(!! 
services!! #
)!!# $
."" 	
Enrich""	 
."" 
FromLogContext"" 
("" 
)""  
)""  !
;""! "
var%% 
connectionString%% 
=%% 
builder%% "
.%%" #
Configuration%%# 0
.%%0 1
GetConnectionString%%1 D
(%%D E
$str%%E X
)%%X Y
??&& 

throw&& 
new&& %
InvalidOperationException&& .
(&&. /
$str&&/ i
)&&i j
;&&j k
builder'' 
.'' 
Services'' 
.'' 
AddDbContext'' !
<''! "
AppDbContext''" .
>''. /
(''/ 0
options''0 7
=>''8 :
options''; B
.''B C
UseSqlServer''C O
(''O P
connectionString''P `
)''` a
)''a b
;''b c
builder** 
.** 
Services** 
.**  
AddJwtAuthentication** )
(**) *
builder*** 1
.**1 2
Configuration**2 ?
)**? @
;**@ A
builder++ 
.++ 
Services++ 
.++ 
AddAuthRateLimiting++ (
(++( )
builder++) 0
.++0 1
Configuration++1 >
)++> ?
;++? @
var,, 
behindReverseProxy,, 
=,, 
builder,, $
.,,$ %
Services,,% -
.,,- .
AddTrustedProxies,,. ?
(,,? @
builder,,@ G
.,,G H
Configuration,,H U
),,U V
;,,V W
builder-- 
.-- 
Services-- 
.-- 
	Configure-- 
<-- 
AdminSeedOptions-- /
>--/ 0
(--0 1
builder--1 8
.--8 9
Configuration--9 F
.--F G

GetSection--G Q
(--Q R
AdminSeedOptions--R b
.--b c
SectionName--c n
)--n o
)--o p
;--p q
builder00 
.00 
Services00 
.00 
AddSingleton00 !
(00! "
TimeProvider00" .
.00. /
System00/ 5
)005 6
;006 7
builder11 
.11 
Services11 
.11 
AddSingleton11 !
<11! "
IPasswordHasher11" 1
,111 2 
BCryptPasswordHasher113 G
>11G H
(11H I
)11I J
;11J K
builder22 
.22 
Services22 
.22 
	AddScoped22 
<22 
ITokenService22 ,
,22, -
JwtTokenService22. =
>22= >
(22> ?
)22? @
;22@ A
builder33 
.33 
Services33 
.33 
	AddScoped33 
<33 
IAuthService33 +
,33+ ,
AuthService33- 8
>338 9
(339 :
)33: ;
;33; <
builder44 
.44 
Services44 
.44 
	AddScoped44 
<44 
IUserService44 +
,44+ ,
UserService44- 8
>448 9
(449 :
)44: ;
;44; <
builder55 
.55 
Services55 
.55 
	AddScoped55 
<55 
ITaskService55 +
,55+ ,
TaskService55- 8
>558 9
(559 :
)55: ;
;55; <
builder66 
.66 
Services66 
.66 
	AddScoped66 
<66 
IDashboardService66 0
,660 1
DashboardService662 B
>66B C
(66C D
)66D E
;66E F
builder77 
.77 
Services77 
.77 
	AddScoped77 
<77 
ICategoryService77 /
,77/ 0
CategoryService771 @
>77@ A
(77A B
)77B C
;77C D
builder88 
.88 
Services88 
.88 "
AddHttpContextAccessor88 +
(88+ ,
)88, -
;88- .
builder99 
.99 
Services99 
.99 
	AddScoped99 
<99 
ICurrentUser99 +
,99+ ,
HttpCurrentUser99- <
>99< =
(99= >
)99> ?
;99? @
builder:: 
.:: 
Services:: 
.:: 
	AddScoped:: 
<:: 
AdminSeeder:: *
>::* +
(::+ ,
)::, -
;::- .
builder;; 
.;; 
Services;; 
.;; 
AddRealtime;;  
(;;  !
);;! "
;;;" #
builder>> 
.>> 
Services>> 
.>> 
AddHealthChecks>> $
(>>$ %
)>>% &
.?? 	
AddDbContextCheck??	 
<?? 
AppDbContext?? '
>??' (
(??( )
$str??) 3
,??3 4
tags??5 9
:??9 :
[??; <
$str??< C
]??C D
)??D E
;??E F
builderBB 
.BB 
ServicesBB 
.BB 
AddControllersBB #
(BB# $
)BB$ %
.CC 	
AddJsonOptionsCC	 
(CC 
optionsCC 
=>CC  "
optionsCC# *
.CC* +!
JsonSerializerOptionsCC+ @
.CC@ A

ConvertersCCA K
.CCK L
AddCCL O
(CCO P
newCCP S#
JsonStringEnumConverterCCT k
(CCk l
)CCl m
)CCm n
)CCn o
;CCo p
builderDD 
.DD 
ServicesDD 
.DD 

AddOpenApiDD 
(DD  
)DD  !
;DD! "
builderGG 
.GG 
ServicesGG 
.GG 
AddProblemDetailsGG &
(GG& '
)GG' (
;GG( )
builderHH 
.HH 
ServicesHH 
.HH 
AddExceptionHandlerHH (
<HH( )"
GlobalExceptionHandlerHH) ?
>HH? @
(HH@ A
)HHA B
;HHB C
varKK 
allowedOriginsKK 
=KK 
builderKK  
.KK  !
ConfigurationKK! .
.KK. /

GetSectionKK/ 9
(KK9 :
$strKK: O
)KKO P
.KKP Q
GetKKQ T
<KKT U
stringKKU [
[KK[ \
]KK\ ]
>KK] ^
(KK^ _
)KK_ `
??KKa c
[KKd e
]KKe f
;KKf g
builderLL 
.LL 
ServicesLL 
.LL 
AddCorsLL 
(LL 
optionsLL $
=>LL% '
optionsLL( /
.LL/ 0
	AddPolicyLL0 9
(LL9 :
$strLL: D
,LLD E
policyLLF L
=>LLM O
policyLLP V
.MM 	
WithOriginsMM	 
(MM 
allowedOriginsMM #
)MM# $
.NN 	
WithMethodsNN	 
(NN 
$strNN 
,NN 
$strNN "
,NN" #
$strNN$ )
,NN) *
$strNN+ 2
,NN2 3
$strNN4 <
)NN< =
.OO 	
WithHeadersOO	 
(OO 
$strOO $
,OO$ %
$strOO& 4
,OO4 5
$strOO6 H
,OOH I
$strOOJ `
)OO` a
.PP 	
WithExposedHeadersPP	 
(PP 
$strPP &
,PP& '
$strPP( 5
,PP5 6
$strPP7 L
,PPL M
TasksControllerPPN ]
.PP] ^!
ExportTruncatedHeaderPP^ s
)PPs t
)PPt u
)PPu v
;PPv w
varRR 
appRR 
=RR 
builderRR 
.RR 
BuildRR 
(RR 
)RR 
;RR 
awaitTT 	
appTT
 
.TT #
InitializeDatabaseAsyncTT %
(TT% &
)TT& '
;TT' (
ifWW 
(WW 
behindReverseProxyWW 
)WW 
{XX 
appYY 
.YY 
UseForwardedHeadersYY 
(YY  
)YY  !
;YY! "
}ZZ 
app^^ 
.^^ $
UseSerilogRequestLogging^^  
(^^  !
)^^! "
;^^" #
app__ 
.__ 
UseMiddleware__ 
<__ %
SecurityHeadersMiddleware__ /
>__/ 0
(__0 1
)__1 2
;__2 3
app`` 
.`` 
UseExceptionHandler`` 
(`` 
)`` 
;`` 
appdd 
.dd 
UseStatusCodePagesdd 
(dd 
asyncdd  
statusCodeContextdd! 2
=>dd3 5
{ee 
varff 
httpContextff 
=ff 
statusCodeContextff +
.ff+ ,
HttpContextff, 7
;ff7 8
vargg 
problemgg 
=gg 
newgg 
ProblemDetailsgg (
{hh 	
Statusii 
=ii 
httpContextii  
.ii  !
Responseii! )
.ii) *

StatusCodeii* 4
,ii4 5
Titlejj 
=jj 
ReasonPhrasesjj !
.jj! "
GetReasonPhrasejj" 1
(jj1 2
httpContextjj2 =
.jj= >
Responsejj> F
.jjF G

StatusCodejjG Q
)jjQ R
,jjR S
Instancekk 
=kk 
httpContextkk "
.kk" #
Requestkk# *
.kk* +
Pathkk+ /
,kk/ 0
}ll 	
;ll	 

problemmm 
.mm 

Extensionsmm 
[mm 
$strmm $
]mm$ %
=mm& '
httpContextmm( 3
.mm3 4
TraceIdentifiermm4 C
;mmC D
awaitnn 
Resultsnn 
.nn 
Problemnn 
(nn 
problemnn %
)nn% &
.nn& '
ExecuteAsyncnn' 3
(nn3 4
httpContextnn4 ?
)nn? @
;nn@ A
}oo 
)oo 
;oo 
ifqq 
(qq 
appqq 
.qq 
Environmentqq 
.qq 
IsDevelopmentqq %
(qq% &
)qq& '
)qq' (
{rr 
appss 
.ss 

MapOpenApiss 
(ss 
)ss 
;ss 
apptt 
.tt !
MapScalarApiReferencett !
(tt! "
)tt" #
;tt# $
}uu 
elseww 
{xx 
appyy 
.yy 
UseHstsyy 
(yy 
)yy 
;yy 
}zz 
if}} 
(}} 
app}} 
.}} 
Configuration}} 
.}} 
GetValue}} "
(}}" #
$str}}# 8
,}}8 9
true}}: >
)}}> ?
)}}? @
{~~ 
app 
. 
UseHttpsRedirection 
(  
)  !
;! "
}
ÄÄ 
app
ÅÅ 
.
ÅÅ 
UseCors
ÅÅ 
(
ÅÅ 
$str
ÅÅ 
)
ÅÅ 
;
ÅÅ 
app
ÇÇ 
.
ÇÇ 
UseRateLimiter
ÇÇ 
(
ÇÇ 
)
ÇÇ 
;
ÇÇ 
app
ÉÉ 
.
ÉÉ 
UseAuthentication
ÉÉ 
(
ÉÉ 
)
ÉÉ 
;
ÉÉ 
app
ÑÑ 
.
ÑÑ 
UseAuthorization
ÑÑ 
(
ÑÑ 
)
ÑÑ 
;
ÑÑ 
app
ÖÖ 
.
ÖÖ 
MapControllers
ÖÖ 
(
ÖÖ 
)
ÖÖ 
;
ÖÖ 
app
ÜÜ 
.
ÜÜ 
MapRealtime
ÜÜ 
(
ÜÜ 
)
ÜÜ 
;
ÜÜ 
app
áá 
.
áá 
MapHealthChecks
áá 
(
áá 
$str
áá &
,
áá& '
new
áá( + 
HealthCheckOptions
áá, >
{
áá? @
	Predicate
ááA J
=
ááK L
_
ááM N
=>
ááO Q
false
ááR W
}
ááX Y
)
ááY Z
;
ááZ [
app
àà 
.
àà 
MapHealthChecks
àà 
(
àà 
$str
àà '
,
àà' (
new
àà) , 
HealthCheckOptions
àà- ?
{
àà@ A
	Predicate
ààB K
=
ààL M
check
ààN S
=>
ààT V
check
ààW \
.
àà\ ]
Tags
àà] a
.
ààa b
Contains
ààb j
(
ààj k
$str
ààk r
)
ààr s
}
ààt u
)
ààu v
;
ààv w
app
ãã 
.
ãã 
MapGet
ãã 
(
ãã 
$str
ãã 
,
ãã 
(
ãã 
TimeProvider
ãã +
time
ãã, 0
)
ãã0 1
=>
ãã2 4
Results
ãã5 <
.
ãã< =
Ok
ãã= ?
(
ãã? @
new
ãã@ C
{
ããD E
status
ããF L
=
ããM N
$str
ããO X
,
ããX Y
timeUtc
ããZ a
=
ããb c
time
ããd h
.
ããh i
	GetUtcNow
ããi r
(
ããr s
)
ããs t
.
ããt u
UtcDateTimeããu Ä
}ããÅ Ç
)ããÇ É
)ããÉ Ñ
.
åå 	$
ExcludeFromDescription
åå	 
(
åå  
)
åå  !
;
åå! "
await
éé 	
app
éé
 
.
éé 
RunAsync
éé 
(
éé 
)
éé 
;
éé 
}èè 
catchêê 
(
êê 
	Exception
êê 
ex
êê 
)
êê 
when
êê 
(
êê 
ex
êê 
is
êê  
not
êê! $"
HostAbortedException
êê% 9
)
êê9 :
{ëë 
Log
íí 
.
íí 
Fatal
íí 
(
íí 
ex
íí 
,
íí 
$str
íí 7
)
íí7 8
;
íí8 9
Environment
ìì 
.
ìì 
ExitCode
ìì 
=
ìì 
$num
ìì 
;
ìì 
}îî 
finallyïï 
{ññ 
await
óó 	
Log
óó
 
.
óó  
CloseAndFlushAsync
óó  
(
óó  !
)
óó! "
;
óó" #
}òò ô
^/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Options/JwtOptions.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Options $
;$ %
public

 
sealed

 
class

 

JwtOptions

 
{ 
public 

const 
string 
SectionName #
=$ %
$str& +
;+ ,
[ 
Required 
] 
public 

string 
Issuer 
{ 
get 
; 
init  $
;$ %
}& '
=( )
string* 0
.0 1
Empty1 6
;6 7
[ 
Required 
] 
public 

string 
Audience 
{ 
get  
;  !
init" &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
[ 
Required 
( 
ErrorMessage 
= 
$str	 â
)
â ä
]
ä ã
[ 
	MinLength 
( 
$num 
, 
ErrorMessage 
=  !
$str" P
)P Q
]Q R
public 

string 
Key 
{ 
get 
; 
init !
;! "
}# $
=% &
string' -
.- .
Empty. 3
;3 4
[ 
Range 

(
 
$num 
, 
$num 
) 
] 
public 

int 
ExpiryMinutes 
{ 
get "
;" #
init$ (
;( )
}* +
=, -
$num. 0
;0 1
} á	
h/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Options/AuthRateLimitOptions.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Options $
;$ %
public 
sealed 
class  
AuthRateLimitOptions (
{ 
public 

const 
string 
SectionName #
=$ %
$str& 9
;9 :
[ 
Range 

(
 
$num 
, 
$num 
) 
] 
public 

int 
PermitLimit 
{ 
get  
;  !
init" &
;& '
}( )
=* +
$num, .
;. /
[ 
Range 

(
 
$num 
, 
$num 
) 
] 
public 

int 
WindowSeconds 
{ 
get "
;" #
init$ (
;( )
}* +
=, -
$num. 0
;0 1
} °	
d/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Options/AdminSeedOptions.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Options $
;$ %
public 
sealed 
class 
AdminSeedOptions $
{ 
public		 

const		 
string		 
SectionName		 #
=		$ %
$str		& 1
;		1 2
public 

string 
FullName 
{ 
get  
;  !
init" &
;& '
}( )
=* +
$str, B
;B C
public 

string 
? 
Email 
{ 
get 
; 
init  $
;$ %
}& '
public 

string 
? 
Password 
{ 
get !
;! "
init# '
;' (
}) *
public 

bool 
ResetPassword 
{ 
get  #
;# $
init% )
;) *
}+ ,
} Î
p/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Middleware/SecurityHeadersMiddleware.cs
	namespace 	
TaskManagement
 
. 
Api 
. 

Middleware '
;' (
public 
sealed 
class %
SecurityHeadersMiddleware -
{		 
private

 
readonly

 
RequestDelegate

 $
_next

% *
;

* +
public 
%
SecurityHeadersMiddleware $
($ %
RequestDelegate% 4
next5 9
)9 :
{ 
_next 
= 
next 
?? 
throw 
new !!
ArgumentNullException" 7
(7 8
nameof8 >
(> ?
next? C
)C D
)D E
;E F
} 
public 

Task 
InvokeAsync 
( 
HttpContext '
context( /
)/ 0
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
context* 1
)1 2
;2 3
context 
. 
Response 
. 

OnStarting #
(# $
($ %
)% &
=>' )
{ 	
var 
headers 
= 
context !
.! "
Response" *
.* +
Headers+ 2
;2 3
headers 
. 
XContentTypeOptions '
=( )
$str* 3
;3 4
headers 
. 
XFrameOptions !
=" #
$str$ *
;* +
headers 
[ 
$str %
]% &
=' (
$str) 6
;6 7
headers 
[ 
$str (
]( )
=* +
$str, V
;V W
headers 
[ 
$str 0
]0 1
=2 3
$str4 A
;A B
if 
( 
! 
IsApiExplorer 
( 
context &
.& '
Request' .
.. /
Path/ 3
)3 4
)4 5
{ 
headers!! 
.!! !
ContentSecurityPolicy!! -
=!!. /
$str!!0 \
;!!\ ]
headers"" 
."" 
CacheControl"" $
=""% &
$str""' 1
;""1 2
}## 
headers%% 
.%% 
Remove%% 
(%% 
$str%% )
)%%) *
;%%* +
return&& 
Task&& 
.&& 
CompletedTask&& %
;&&% &
}'' 	
)''	 

;''
 
return)) 
_next)) 
()) 
context)) 
))) 
;)) 
}** 
private,, 
static,, 
bool,, 
IsApiExplorer,, %
(,,% &

PathString,,& 0
path,,1 5
),,5 6
=>,,7 9
path-- 
.-- 
StartsWithSegments-- 
(--  
$str--  )
,--) *
StringComparison--+ ;
.--; <
OrdinalIgnoreCase--< M
)--M N
||.. 

path.. 
... 
StartsWithSegments.. "
(.." #
$str..# -
,..- .
StringComparison../ ?
...? @
OrdinalIgnoreCase..@ Q
)..Q R
;..R S
}// ù/
m/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Middleware/GlobalExceptionHandler.cs
	namespace 	
TaskManagement
 
. 
Api 
. 

Middleware '
;' (
public 
sealed 
class "
GlobalExceptionHandler *
:+ ,
IExceptionHandler- >
{ 
private 
readonly 
ILogger 
< "
GlobalExceptionHandler 3
>3 4
_logger5 <
;< =
private 
readonly "
IProblemDetailsService +"
_problemDetailsService, B
;B C
public 
"
GlobalExceptionHandler !
(! "
ILogger 
< "
GlobalExceptionHandler &
>& '
logger( .
,. /"
IProblemDetailsService !
problemDetailsService 4
)4 5
{ 
_logger 
= 
logger 
?? 
throw !
new" %!
ArgumentNullException& ;
(; <
nameof< B
(B C
loggerC I
)I J
)J K
;K L"
_problemDetailsService 
=  !
problemDetailsService! 6
??7 9
throw: ?
new@ C!
ArgumentNullExceptionD Y
(Y Z
nameofZ `
(` a!
problemDetailsServicea v
)v w
)w x
;x y
} 
public 

async 
	ValueTask 
< 
bool 
>  
TryHandleAsync! /
(/ 0
HttpContext 
httpContext 
,  
	Exception 
	exception 
, 
CancellationToken 
cancellationToken +
)+ ,
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
httpContext* 5
)5 6
;6 7!
ArgumentNullException   
.   
ThrowIfNull   )
(  ) *
	exception  * 3
)  3 4
;  4 5
ProblemDetails"" 
problem"" 
;"" 
if$$ 

($$ 
	exception$$ 
is$$ 
AppException$$ %
appException$$& 2
)$$2 3
{%% 	
_logger&& 
.&& 
HandledException&& $
(&&$ %
	exception'' 
.'' 
GetType'' !
(''! "
)''" #
.''# $
Name''$ (
,''( )
httpContext(( 
.(( 
Request(( #
.((# $
Method(($ *
,((* +
httpContext)) 
.)) 
Request)) #
.))# $
Path))$ (
,))( )
	exception** 
.** 
Message** !
)**! "
;**" #
problem,, 
=,, 
new,, 
ProblemDetails,, (
{-- 
Status.. 
=.. 
appException.. %
...% &

StatusCode..& 0
,..0 1
Title// 
=// 
appException// $
.//$ %
Title//% *
,//* +
Detail00 
=00 
appException00 %
.00% &
Message00& -
,00- .
}11 
;11 
}22 	
else33 
{44 	
_logger55 
.55 
UnhandledException55 &
(55& '
	exception55' 0
,550 1
httpContext552 =
.55= >
Request55> E
.55E F
Method55F L
,55L M
httpContext55N Y
.55Y Z
Request55Z a
.55a b
Path55b f
)55f g
;55g h
problem77 
=77 
new77 
ProblemDetails77 (
{88 
Status99 
=99 
StatusCodes99 $
.99$ %(
Status500InternalServerError99% A
,99A B
Title:: 
=:: 
$str:: 6
,::6 7
Detail;; 
=;; 
$str;; T
,;;T U
}<< 
;<< 
}== 	
problem?? 
.?? 
Instance?? 
=?? 
httpContext?? &
.??& '
Request??' .
.??. /
Path??/ 3
;??3 4
problem@@ 
.@@ 

Extensions@@ 
[@@ 
$str@@ $
]@@$ %
=@@& '
httpContext@@( 3
.@@3 4
TraceIdentifier@@4 C
;@@C D
httpContextBB 
.BB 
ResponseBB 
.BB 

StatusCodeBB '
=BB( )
problemBB* 1
.BB1 2
StatusBB2 8
??BB9 ;
StatusCodesBB< G
.BBG H(
Status500InternalServerErrorBBH d
;BBd e
varDD 
writtenDD 
=DD 
awaitDD "
_problemDetailsServiceDD 2
.DD2 3
TryWriteAsyncDD3 @
(DD@ A
newDDA D!
ProblemDetailsContextDDE Z
{EE 	
HttpContextFF 
=FF 
httpContextFF %
,FF% &
ProblemDetailsGG 
=GG 
problemGG $
,GG$ %
	ExceptionHH 
=HH 
	exceptionHH !
,HH! "
}II 	
)II	 

;II
 
ifNN 

(NN 
!NN 
writtenNN 
)NN 
{OO 	
awaitPP 
httpContextPP 
.PP 
ResponsePP &
.PP& '
WriteAsJsonAsyncPP' 7
(PP7 8
problemQQ 
,QQ 
optionsRR 
:RR 
nullRR 
,RR 
contentTypeSS 
:SS 
$strSS 7
,SS7 8
cancellationTokenTT !
:TT! "
cancellationTokenTT# 4
)TT4 5
;TT5 6
}UU 	
returnWW 
trueWW 
;WW 
}XX 
}YY ¢t
_/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Logging/LogMessages.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Logging $
;$ %
internal 
static	 
partial 
class 
LogMessages )
{ 
[ 
LoggerMessage 
( 
EventId 
= 
$num !
,! "
Level# (
=) *
LogLevel+ 3
.3 4
Information4 ?
,? @
MessageA H
=I J
$strK l
)l m
]m n
public 

static 
partial 
void 
ApplyingMigrations 1
(1 2
this2 6
ILogger7 >
logger? E
)E F
;F G
[ 
LoggerMessage 
( 
EventId 
= 
$num !
,! "
Level# (
=) *
LogLevel+ 3
.3 4
Information4 ?
,? @
MessageA H
=I J
$strK c
)c d
]d e
public 

static 
partial 
void 
DatabaseUpToDate /
(/ 0
this0 4
ILogger5 <
logger= C
)C D
;D E
[ 
LoggerMessage 
( 
EventId 
= 
$num !
,! "
Level# (
=) *
LogLevel+ 3
.3 4
Information4 ?
,? @
MessageA H
=I J
$strK j
)j k
]k l
public 

static 
partial 
void 
AdminSeeded *
(* +
this+ /
ILogger0 7
logger8 >
)> ?
;? @
[ 
LoggerMessage 
( 
EventId 
= 
$num !
,! "
Level# (
=) *
LogLevel+ 3
.3 4
Warning4 ;
,; <
Message 
= 
$str	 Ä
)
Ä Å
]
Å Ç
public 

static 
partial 
void "
AdminSeedNotConfigured 5
(5 6
this6 :
ILogger; B
loggerC I
)I J
;J K
[ 
LoggerMessage 
( 
EventId 
= 
$num !
,! "
Level# (
=) *
LogLevel+ 3
.3 4
Warning4 ;
,; <
Message 
= 
$str `
)` a
]a b
public 

static 
partial 
void 
AdminSeedEmailTaken 2
(2 3
this3 7
ILogger8 ?
logger@ F
)F G
;G H
[ 
LoggerMessage 
( 
EventId 
= 
$num !
,! "
Level# (
=) *
LogLevel+ 3
.3 4
Warning4 ;
,; <
Message   
=   
$str   }
)  } ~
]  ~ 
public!! 

static!! 
partial!! 
void!! $
AdminSeedPasswordTooLong!! 7
(!!7 8
this!!8 <
ILogger!!= D
logger!!E K
,!!K L
int!!M P
	maxLength!!Q Z
)!!Z [
;!![ \
[## 
LoggerMessage## 
(## 
EventId## 
=## 
$num## !
,##! "
Level### (
=##) *
LogLevel##+ 3
.##3 4
Warning##4 ;
,##; <
Message$$ 
=$$ 
$str	$$ é
)
$$é è
]
$$è ê
public%% 

static%% 
partial%% 
void%% 
AdminPasswordReset%% 1
(%%1 2
this%%2 6
ILogger%%7 >
logger%%? E
,%%E F
int%%G J
userId%%K Q
)%%Q R
;%%R S
['' 
LoggerMessage'' 
('' 
EventId'' 
='' 
$num'' !
,''! "
Level''# (
='') *
LogLevel''+ 3
.''3 4
Warning''4 ;
,''; <
Message(( 
=(( 
$str	(( Ä
)
((Ä Å
]
((Å Ç
public)) 

static)) 
partial)) 
void)) +
AdminPasswordResetEmailMismatch)) >
())> ?
this))? C
ILogger))D K
logger))L R
)))R S
;))S T
[,, 
LoggerMessage,, 
(,, 
EventId,, 
=,, 
$num,, !
,,,! "
Level,,# (
=,,) *
LogLevel,,+ 3
.,,3 4
Information,,4 ?
,,,? @
Message,,A H
=,,I J
$str,,K q
),,q r
],,r s
public-- 

static-- 
partial-- 
void-- 
UserRegistered-- -
(--- .
this--. 2
ILogger--3 :
logger--; A
,--A B
int--C F
userId--G M
)--M N
;--N O
[// 
LoggerMessage// 
(// 
EventId// 
=// 
$num// !
,//! "
Level//# (
=//) *
LogLevel//+ 3
.//3 4
Information//4 ?
,//? @
Message//A H
=//I J
$str//K d
)//d e
]//e f
public00 

static00 
partial00 
void00 
UserLoggedIn00 +
(00+ ,
this00, 0
ILogger001 8
logger009 ?
,00? @
int00A D
userId00E K
)00K L
;00L M
[22 
LoggerMessage22 
(22 
EventId22 
=22 
$num22 !
,22! "
Level22# (
=22) *
LogLevel22+ 3
.223 4
Warning224 ;
,22; <
Message22= D
=22E F
$str22G ]
)22] ^
]22^ _
public33 

static33 
partial33 
void33 
LoginFailed33 *
(33* +
this33+ /
ILogger330 7
logger338 >
)33> ?
;33? @
[55 
LoggerMessage55 
(55 
EventId55 
=55 
$num55 !
,55! "
Level55# (
=55) *
LogLevel55+ 3
.553 4
Information554 ?
,55? @
Message55A H
=55I J
$str	55K ä
)
55ä ã
]
55ã å
public66 

static66 
partial66 
void66 
PasswordChanged66 .
(66. /
this66/ 3
ILogger664 ;
logger66< B
,66B C
int66D G
userId66H N
)66N O
;66O P
[88 
LoggerMessage88 
(88 
EventId88 
=88 
$num88 !
,88! "
Level88# (
=88) *
LogLevel88+ 3
.883 4
Warning884 ;
,88; <
Message88= D
=88E F
$str88G q
)88q r
]88r s
public99 

static99 
partial99 
void99  
RevokedTokenRejected99 3
(993 4
this994 8
ILogger999 @
logger99A G
)99G H
;99H I
[;; 
LoggerMessage;; 
(;; 
EventId;; 
=;; 
$num;; !
,;;! "
Level;;# (
=;;) *
LogLevel;;+ 3
.;;3 4
Information;;4 ?
,;;? @
Message;;A H
=;;I J
$str;;K y
);;y z
];;z {
public<< 

static<< 
partial<< 
void<< 
UserDeleted<< *
(<<* +
this<<+ /
ILogger<<0 7
logger<<8 >
,<<> ?
int<<@ C
userId<<D J
,<<J K
int<<L O
adminId<<P W
)<<W X
;<<X Y
[?? 
LoggerMessage?? 
(?? 
EventId?? 
=?? 
$num?? !
,??! "
Level??# (
=??) *
LogLevel??+ 3
.??3 4
Information??4 ?
,??? @
Message??A H
=??I J
$str??K s
)??s t
]??t u
public@@ 

static@@ 
partial@@ 
void@@ 
TaskCreated@@ *
(@@* +
this@@+ /
ILogger@@0 7
logger@@8 >
,@@> ?
int@@@ C
taskId@@D J
,@@J K
int@@L O
userId@@P V
)@@V W
;@@W X
[BB 
LoggerMessageBB 
(BB 
EventIdBB 
=BB 
$numBB !
,BB! "
LevelBB# (
=BB) *
LogLevelBB+ 3
.BB3 4
InformationBB4 ?
,BB? @
MessageBBA H
=BBI J
$strBBK s
)BBs t
]BBt u
publicCC 

staticCC 
partialCC 
voidCC 
TaskUpdatedCC *
(CC* +
thisCC+ /
ILoggerCC0 7
loggerCC8 >
,CC> ?
intCC@ C
taskIdCCD J
,CCJ K
intCCL O
userIdCCP V
)CCV W
;CCW X
[EE 
LoggerMessageEE 
(EE 
EventIdEE 
=EE 
$numEE !
,EE! "
LevelEE# (
=EE) *
LogLevelEE+ 3
.EE3 4
InformationEE4 ?
,EE? @
MessageEEA H
=EEI J
$str	EEK ö
)
EEö õ
]
EEõ ú
publicFF 

staticFF 
partialFF 
voidFF 
TaskStatusChangedFF 0
(FF0 1
thisFF1 5
ILoggerFF6 =
loggerFF> D
,FFD E
intFFF I
taskIdFFJ P
,FFP Q
TaskItemStatusFFR `
	oldStatusFFa j
,FFj k
TaskItemStatusFFl z
	newStatus	FF{ Ñ
,
FFÑ Ö
int
FFÜ â
userId
FFä ê
)
FFê ë
;
FFë í
[HH 
LoggerMessageHH 
(HH 
EventIdHH 
=HH 
$numHH !
,HH! "
LevelHH# (
=HH) *
LogLevelHH+ 3
.HH3 4
InformationHH4 ?
,HH? @
MessageHHA H
=HHI J
$strHHK s
)HHs t
]HHt u
publicII 

staticII 
partialII 
voidII 
TaskDeletedII *
(II* +
thisII+ /
ILoggerII0 7
loggerII8 >
,II> ?
intII@ C
taskIdIID J
,IIJ K
intIIL O
userIdIIP V
)IIV W
;IIW X
[KK 
LoggerMessageKK 
(KK 
EventIdKK 
=KK 
$numKK !
,KK! "
LevelKK# (
=KK) *
LogLevelKK+ 3
.KK3 4
InformationKK4 ?
,KK? @
MessageKKA H
=KKI J
$strKKK k
)KKk l
]KKl m
publicLL 

staticLL 
partialLL 
voidLL 
CategoryChangedLL .
(LL. /
thisLL/ 3
ILoggerLL4 ;
loggerLL< B
,LLB C
intLLD G

categoryIdLLH R
,LLR S
stringLLT Z
changeLL[ a
)LLa b
;LLb c
[OO 
LoggerMessageOO 
(OO 
EventIdOO 
=OO 
$numOO !
,OO! "
LevelOO# (
=OO) *
LogLevelOO+ 3
.OO3 4
DebugOO4 9
,OO9 :
MessageOO; B
=OOC D
$strOOE n
)OOn o
]OOo p
publicPP 

staticPP 
partialPP 
voidPP 
RealtimeConnectedPP 0
(PP0 1
thisPP1 5
ILoggerPP6 =
loggerPP> D
,PPD E
intPPF I
userIdPPJ P
)PPP Q
;PPQ R
[RR 
LoggerMessageRR 
(RR 
EventIdRR 
=RR 
$numRR !
,RR! "
LevelRR# (
=RR) *
LogLevelRR+ 3
.RR3 4
InformationRR4 ?
,RR? @
MessageRRA H
=RRI J
$str	RRK ü
)
RRü †
]
RR† °
publicSS 

staticSS 
partialSS 
voidSS %
RealtimeConnectionsClosedSS 8
(SS8 9
thisSS9 =
ILoggerSS> E
loggerSSF L
,SSL M
intSSN Q
userIdSSR X
,SSX Y
intSSZ ]
countSS^ c
)SSc d
;SSd e
[UU 
LoggerMessageUU 
(UU 
EventIdUU 
=UU 
$numUU !
,UU! "
LevelUU# (
=UU) *
LogLevelUU+ 3
.UU3 4
WarningUU4 ;
,UU; <
MessageUU= D
=UUE F
$strUUG y
)UUy z
]UUz {
publicVV 

staticVV 
partialVV 
voidVV  
RealtimeNotifyFailedVV 3
(VV3 4
thisVV4 8
ILoggerVV9 @
loggerVVA G
,VVG H
	ExceptionVVI R
	exceptionVVS \
,VV\ ]
intVV^ a
taskIdVVb h
)VVh i
;VVi j
[YY 
LoggerMessageYY 
(YY 
EventIdYY 
=YY 
$numYY !
,YY! "
LevelYY# (
=YY) *
LogLevelYY+ 3
.YY3 4
WarningYY4 ;
,YY; <
MessageYY= D
=YYE F
$strYYG }
)YY} ~
]YY~ 
publicZZ 

staticZZ 
partialZZ 
voidZZ 
HandledExceptionZZ /
(ZZ/ 0
thisZZ0 4
ILoggerZZ5 <
loggerZZ= C
,ZZC D
stringZZE K
exceptionTypeZZL Y
,ZZY Z
stringZZ[ a
methodZZb h
,ZZh i
stringZZj p
pathZZq u
,ZZu v
stringZZw }
detail	ZZ~ Ñ
)
ZZÑ Ö
;
ZZÖ Ü
[\\ 
LoggerMessage\\ 
(\\ 
EventId\\ 
=\\ 
$num\\ !
,\\! "
Level\\# (
=\\) *
LogLevel\\+ 3
.\\3 4
Error\\4 9
,\\9 :
Message\\; B
=\\C D
$str\\E m
)\\m n
]\\n o
public]] 

static]] 
partial]] 
void]] 
UnhandledException]] 1
(]]1 2
this]]2 6
ILogger]]7 >
logger]]? E
,]]E F
	Exception]]G P
	exception]]Q Z
,]]Z [
string]]\ b
method]]c i
,]]i j
string]]k q
path]]r v
)]]v w
;]]w x
}^^ ù'
m/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Extensions/TrustedProxyExtensions.cs
	namespace 	
TaskManagement
 
. 
Api 
. 

Extensions '
;' (
public 
static 
class "
TrustedProxyExtensions *
{ 
public 

const 
string 
KnownProxiesKey '
=( )
$str* E
;E F
public 

static 
bool 
AddTrustedProxies (
(( )
this) -
IServiceCollection. @
servicesA I
,I J
IConfigurationK Y
configurationZ g
)g h
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
services* 2
)2 3
;3 4!
ArgumentNullException 
. 
ThrowIfNull )
() *
configuration* 7
)7 8
;8 9
var 
proxies 
= 
configuration #
.# $

GetSection$ .
(. /
KnownProxiesKey/ >
)> ?
.? @
Get@ C
<C D
stringD J
[J K
]K L
>L M
(M N
)N O
??P R
[S T
]T U
;U V
if 

( 
proxies 
. 
Length 
== 
$num 
)  
{ 	
return 
false 
; 
} 	
var 
	addresses 
= 
ParseProxies $
($ %
proxies% ,
), -
;- .
services 
. 
	Configure 
< #
ForwardedHeadersOptions 2
>2 3
(3 4
options4 ;
=>< >
Apply? D
(D E
optionsE L
,L M
	addressesN W
)W X
)X Y
;Y Z
return 
true 
; 
} 
public!! 

static!! 
IReadOnlyList!! 
<!!  
	IPAddress!!  )
>!!) *
ParseProxies!!+ 7
(!!7 8
IEnumerable!!8 C
<!!C D
string!!D J
>!!J K
values!!L R
)!!R S
{"" !
ArgumentNullException## 
.## 
ThrowIfNull## )
(##) *
values##* 0
)##0 1
;##1 2
return%% 
values%% 
.&& 
Select&& 
(&& 
value&& 
=>&& 
	IPAddress&& &
.&&& '
TryParse&&' /
(&&/ 0
value&&0 5
?&&5 6
.&&6 7
Trim&&7 ;
(&&; <
)&&< =
,&&= >
out&&? B
var&&C F
address&&G N
)&&N O
?'' 
address'' 
:(( 
throw(( 
new(( %
InvalidOperationException(( 5
(((5 6
$")) 
$str)) 
{)) 
value)) 
})) 
$str)) #
{))# $
KnownProxiesKey))$ 3
}))3 4
$str))4 z
"))z {
))){ |
)))| }
.** 
ToList** 
(** 
)** 
;** 
}++ 
public-- 

static-- 
void-- 
Apply-- 
(-- #
ForwardedHeadersOptions-- 4
options--5 <
,--< =
IEnumerable--> I
<--I J
	IPAddress--J S
>--S T
proxies--U \
)--\ ]
{.. !
ArgumentNullException// 
.// 
ThrowIfNull// )
(//) *
options//* 1
)//1 2
;//2 3!
ArgumentNullException00 
.00 
ThrowIfNull00 )
(00) *
proxies00* 1
)001 2
;002 3
options22 
.22 
ForwardedHeaders22  
=22! "
ForwardedHeaders22# 3
.223 4
XForwardedFor224 A
|22B C
ForwardedHeaders22D T
.22T U
XForwardedProto22U d
;22d e
options44 
.44 
ForwardLimit44 
=44 
$num44  
;44  !
options66 
.66 
KnownProxies66 
.66 
Clear66 "
(66" #
)66# $
;66$ %
options77 
.77 
KnownIPNetworks77 
.77  
Clear77  %
(77% &
)77& '
;77' (
foreach88 
(88 
var88 
proxy88 
in88 
proxies88 %
)88% &
{99 	
options:: 
.:: 
KnownProxies::  
.::  !
Add::! $
(::$ %
proxy::% *
)::* +
;::+ ,
};; 	
}<< 
}== é-
m/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Extensions/RateLimitingExtensions.cs
	namespace 	
TaskManagement
 
. 
Api 
. 

Extensions '
;' (
public		 
static		 
class		 "
RateLimitingExtensions		 *
{

 
public 

const 
string 

AuthPolicy "
=# $
$str% +
;+ ,
public 

static 
IServiceCollection $
AddAuthRateLimiting% 8
(8 9
this9 =
IServiceCollection> P
servicesQ Y
,Y Z
IConfiguration[ i
configurationj w
)w x
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
services* 2
)2 3
;3 4!
ArgumentNullException 
. 
ThrowIfNull )
() *
configuration* 7
)7 8
;8 9
services 
. 

AddOptions 
<  
AuthRateLimitOptions 0
>0 1
(1 2
)2 3
. 
Bind 
( 
configuration 
.  

GetSection  *
(* + 
AuthRateLimitOptions+ ?
.? @
SectionName@ K
)K L
)L M
. #
ValidateDataAnnotations $
($ %
)% &
. 
ValidateOnStart 
( 
) 
; 
services 
. 
AddRateLimiter 
(  
limiter  '
=>( *
{ 	
limiter 
. 
RejectionStatusCode '
=( )
StatusCodes* 5
.5 6$
Status429TooManyRequests6 N
;N O
limiter   
.   
	AddPolicy   
(   

AuthPolicy   (
,  ( )
httpContext  * 5
=>  6 8
{!! 
var"" 
options"" 
="" 
httpContext"" )
."") *
RequestServices""* 9
.""9 :
GetRequiredService"": L
<""L M
IOptions""M U
<""U V 
AuthRateLimitOptions""V j
>""j k
>""k l
(""l m
)""m n
.""n o
Value""o t
;""t u
var## 
	clientKey## 
=## 
httpContext##  +
.##+ ,

Connection##, 6
.##6 7
RemoteIpAddress##7 F
?##F G
.##G H
ToString##H P
(##P Q
)##Q R
??##S U
$str##V _
;##_ `
return%% 
RateLimitPartition%% )
.%%) *!
GetFixedWindowLimiter%%* ?
(%%? @
	clientKey%%@ I
,%%I J
_%%K L
=>%%M O
new%%P S)
FixedWindowRateLimiterOptions%%T q
{&& 
PermitLimit'' 
=''  !
options''" )
.'') *
PermitLimit''* 5
,''5 6
Window(( 
=(( 
TimeSpan(( %
.((% &
FromSeconds((& 1
(((1 2
options((2 9
.((9 :
WindowSeconds((: G
)((G H
,((H I

QueueLimit)) 
=))  
$num))! "
,))" #
}** 
)** 
;** 
}++ 
)++ 
;++ 
limiter-- 
.-- 

OnRejected-- 
=--  
async--! &
(--' (
context--( /
,--/ 0
cancellationToken--1 B
)--B C
=>--D F
{.. 
var// 
response// 
=// 
context// &
.//& '
HttpContext//' 2
.//2 3
Response//3 ;
;//; <
if11 
(11 
context11 
.11 
Lease11 !
.11! "
TryGetMetadata11" 0
(110 1
MetadataName111 =
.11= >

RetryAfter11> H
,11H I
out11J M
var11N Q

retryAfter11R \
)11\ ]
)11] ^
{22 
response33 
.33 
Headers33 $
.33$ %

RetryAfter33% /
=330 1
(332 3
(333 4
int334 7
)337 8
Math338 <
.33< =
Ceiling33= D
(33D E

retryAfter33E O
.33O P
TotalSeconds33P \
)33\ ]
)33] ^
.33^ _
ToString33_ g
(33g h
CultureInfo33h s
.33s t
InvariantCulture	33t Ñ
)
33Ñ Ö
;
33Ö Ü
}44 
await66 
response66 
.66 
WriteAsJsonAsync66 /
(66/ 0
new77 
ProblemDetails77 &
{88 
Status99 
=99  
StatusCodes99! ,
.99, -$
Status429TooManyRequests99- E
,99E F
Title:: 
=:: 
$str::  3
,::3 4
Detail;; 
=;;  
$str;;! Y
,;;Y Z
Instance<<  
=<<! "
context<<# *
.<<* +
HttpContext<<+ 6
.<<6 7
Request<<7 >
.<<> ?
Path<<? C
,<<C D
}== 
,== 
options>> 
:>> 
null>> !
,>>! "
contentType?? 
:??  
$str??! ;
,??; <
cancellationToken@@ %
:@@% &
cancellationToken@@' 8
)@@8 9
;@@9 :
}AA 
;AA 
}BB 	
)BB	 

;BB
 
returnDD 
servicesDD 
;DD 
}EE 
}FF õ
p/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Extensions/ClaimsPrincipalExtensions.cs
	namespace 	
TaskManagement
 
. 
Api 
. 

Extensions '
;' (
public 
static 
class %
ClaimsPrincipalExtensions -
{		 
public 

static 
int 
	GetUserId 
(  
this  $
ClaimsPrincipal% 4
	principal5 >
)> ?
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
	principal* 3
)3 4
;4 5
var 
value 
= 
	principal 
. 
FindFirstValue ,
(, -
AuthClaimTypes- ;
.; <
UserId< B
)B C
;C D
if 

( 
! 
int 
. 
TryParse 
( 
value 
,  
NumberStyles! -
.- .
Integer. 5
,5 6
CultureInfo7 B
.B C
InvariantCultureC S
,S T
outU X
varY \
userId] c
)c d
)d e
{ 	
throw 
new !
UnauthorizedException +
(+ ,
$str, `
)` a
;a b
} 	
return 
userId 
; 
} 
} ¸<
o/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Extensions/AuthenticationExtensions.cs
	namespace 	
TaskManagement
 
. 
Api 
. 

Extensions '
;' (
public 
static 
class $
AuthenticationExtensions ,
{ 
public 

const 
string 
	AdminRole !
=" #
$str$ +
;+ ,
public 

const 
string 
UserRole  
=! "
$str# )
;) *
public 

static 
IServiceCollection $ 
AddJwtAuthentication% 9
(9 :
this: >
IServiceCollection? Q
servicesR Z
,Z [
IConfiguration\ j
configurationk x
)x y
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
services* 2
)2 3
;3 4!
ArgumentNullException 
. 
ThrowIfNull )
() *
configuration* 7
)7 8
;8 9
services 
. 

AddOptions 
< 

JwtOptions &
>& '
(' (
)( )
. 
Bind 
( 
configuration 
.  

GetSection  *
(* +

JwtOptions+ 5
.5 6
SectionName6 A
)A B
)B C
. #
ValidateDataAnnotations $
($ %
)% &
. 
ValidateOnStart 
( 
) 
; 
services 
. 
AddAuthentication "
(" #
JwtBearerDefaults# 4
.4 5 
AuthenticationScheme5 I
)I J
.J K
AddJwtBearerK W
(W X
)X Y
;Y Z
services!! 
.!! 

AddOptions!! 
<!! 
JwtBearerOptions!! ,
>!!, -
(!!- .
JwtBearerDefaults!!. ?
.!!? @ 
AuthenticationScheme!!@ T
)!!T U
."" 
	Configure"" 
<"" 
IOptions"" 
<""  

JwtOptions""  *
>""* +
>""+ ,
("", -
(""- .
bearer"". 4
,""4 5

jwtOptions""6 @
)""@ A
=>""B D
{## 
var$$ 
jwt$$ 
=$$ 

jwtOptions$$ $
.$$$ %
Value$$% *
;$$* +
bearer%% 
.%% 
MapInboundClaims%% '
=%%( )
false%%* /
;%%/ 0
bearer&& 
.&& %
TokenValidationParameters&& 0
=&&1 2
new&&3 6%
TokenValidationParameters&&7 P
{'' 
ValidateIssuer(( "
=((# $
true((% )
,(() *
ValidIssuer)) 
=))  !
jwt))" %
.))% &
Issuer))& ,
,)), -
ValidateAudience** $
=**% &
true**' +
,**+ ,
ValidAudience++ !
=++" #
jwt++$ '
.++' (
Audience++( 0
,++0 1$
ValidateIssuerSigningKey,, ,
=,,- .
true,,/ 3
,,,3 4
IssuerSigningKey-- $
=--% &
new--' * 
SymmetricSecurityKey--+ ?
(--? @
Encoding--@ H
.--H I
UTF8--I M
.--M N
GetBytes--N V
(--V W
jwt--W Z
.--Z [
Key--[ ^
)--^ _
)--_ `
,--` a
ValidateLifetime.. $
=..% &
true..' +
,..+ ,
	ClockSkew// 
=// 
TimeSpan//  (
.//( )
FromMinutes//) 4
(//4 5
$num//5 6
)//6 7
,//7 8
NameClaimType00 !
=00" #
AuthClaimTypes00$ 2
.002 3
Name003 7
,007 8
RoleClaimType11 !
=11" #
AuthClaimTypes11$ 2
.112 3
Role113 7
,117 8
}22 
;22 
bearer55 
.55 
Events55 
=55 
new55  #
JwtBearerEvents55$ 3
{66 
OnMessageReceived;; %
=;;& '
context;;( /
=>;;0 2
{<< 
if== 
(== 
context== #
.==# $
HttpContext==$ /
.==/ 0
Request==0 7
.==7 8
Path==8 <
.==< =
StartsWithSegments=== O
(==O P
TaskHub==P W
.==W X
Path==X \
,==\ ]
StringComparison==^ n
.==n o
OrdinalIgnoreCase	==o Ä
)
==Ä Å
&&>> 
string>> %
.>>% &
IsNullOrEmpty>>& 3
(>>3 4
context>>4 ;
.>>; <
Request>>< C
.>>C D
Headers>>D K
.>>K L
Authorization>>L Y
)>>Y Z
&&?? 
context?? &
.??& '
Request??' .
.??. /
Query??/ 4
.??4 5
TryGetValue??5 @
(??@ A
$str??A O
,??O P
out??Q T
var??U X
token??Y ^
)??^ _
&&@@ 
token@@ $
.@@$ %
Count@@% *
==@@+ -
$num@@. /
&&AA 
!AA  
stringAA  &
.AA& '
IsNullOrEmptyAA' 4
(AA4 5
tokenAA5 :
[AA: ;
$numAA; <
]AA< =
)AA= >
)AA> ?
{BB 
contextCC #
.CC# $
TokenCC$ )
=CC* +
tokenCC, 1
[CC1 2
$numCC2 3
]CC3 4
;CC4 5
}DD 
returnFF 
TaskFF #
.FF# $
CompletedTaskFF$ 1
;FF1 2
}GG 
,GG 
OnTokenValidatedHH $
=HH% &
asyncHH' ,
contextHH- 4
=>HH5 7
{II 
varJJ 
dbJJ 
=JJ  
contextJJ! (
.JJ( )
HttpContextJJ) 4
.JJ4 5
RequestServicesJJ5 D
.JJD E
GetRequiredServiceJJE W
<JJW X
AppDbContextJJX d
>JJd e
(JJe f
)JJf g
;JJg h
ifKK 
(KK 
contextKK #
.KK# $
	PrincipalKK$ -
isKK. 0
nullKK1 5
||LL 
!LL  
awaitLL  %$
TokenRevocationValidatorLL& >
.LL> ?"
IsTokenStillValidAsyncLL? U
(LLU V
contextLLV ]
.LL] ^
	PrincipalLL^ g
,LLg h
dbLLi k
,LLk l
contextLLm t
.LLt u
HttpContext	LLu Ä
.
LLÄ Å
RequestAborted
LLÅ è
)
LLè ê
)
LLê ë
{MM 
contextNN #
.NN# $
HttpContextNN$ /
.NN/ 0
RequestServicesNN0 ?
.NN? @
GetRequiredServiceNN@ R
<NNR S
ILoggerFactoryNNS a
>NNa b
(NNb c
)NNc d
.OO  !
CreateLoggerOO! -
(OO- .
nameofOO. 4
(OO4 5$
TokenRevocationValidatorOO5 M
)OOM N
)OON O
.PP  ! 
RevokedTokenRejectedPP! 5
(PP5 6
)PP6 7
;PP7 8
contextQQ #
.QQ# $
FailQQ$ (
(QQ( )
$strQQ) M
)QQM N
;QQN O
}RR 
}SS 
,SS 
}TT 
;TT 
}UU 
)UU 
;UU 
servicesWW 
.WW 
AddAuthorizationWW !
(WW! "
)WW" #
;WW# $
returnYY 
servicesYY 
;YY 
}ZZ 
}[[ ≤.
Z/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Export/TaskCsv.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Export #
;# $
public 
static 
class 
TaskCsv 
{ 
public 

static 
readonly 
string !
[! "
]" #
Columns$ +
=, -
[ 
$str 
, 
$str 
, 
$str $
,$ %
$str& .
,. /
$str0 :
,: ;
$str< E
,E F
$strG Q
,Q R
$str 
, 
$str !
,! "
$str# 1
,1 2
$str3 C
,C D
] 
; 
public 

static 
string 
Write 
( 
IEnumerable *
<* +
TaskDto+ 2
>2 3
tasks4 9
)9 :
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
tasks* /
)/ 0
;0 1
var 
csv 
= 
new 
StringBuilder #
(# $
)$ %
;% &
	AppendRow 
( 
csv 
, 
Columns 
) 
;  
foreach 
( 
var 
task 
in 
tasks "
)" #
{ 	
	AppendRow 
( 
csv 
, 
[ 
task 
. 
Id 
. 
ToString  
(  !
CultureInfo! ,
., -
InvariantCulture- =
)= >
,> ?
task 
. 
Title 
, 
task 
. 
Description  
,  !
task   
.   
Status   
,   
task!! 
.!! 
Priority!! 
,!! 
task"" 
."" 
DueDate"" 
?"" 
."" 
ToString"" &
(""& '
$str""' 3
,""3 4
CultureInfo""5 @
.""@ A
InvariantCulture""A Q
)""Q R
,""R S
task## 
.## 
Category## 
?## 
.## 
Name## #
,### $
task$$ 
.$$ 

AssignedTo$$ 
?$$  
.$$  !
FullName$$! )
,$$) *
task%% 
.%% 
	CreatedBy%% 
?%% 
.%%  
FullName%%  (
,%%( )
	Timestamp&& 
(&& 
task&& 
.&& 
	CreatedAt&& (
)&&( )
,&&) *
task'' 
.'' 
CompletedAt''  
is''! #
{''$ %
}''& '
	completed''( 1
?''2 3
	Timestamp''4 =
(''= >
	completed''> G
)''G H
:''I J
null''K O
,''O P
](( 
)(( 
;(( 
})) 	
return++ 
csv++ 
.++ 
ToString++ 
(++ 
)++ 
;++ 
},, 
private.. 
static.. 
string.. 
	Timestamp.. #
(..# $
DateTime..$ ,
value..- 2
)..2 3
=>..4 6
value// 
.// 
ToString// 
(// 
$str// 1
,//1 2
CultureInfo//3 >
.//> ?
InvariantCulture//? O
)//O P
;//P Q
private11 
static11 
void11 
	AppendRow11 !
(11! "
StringBuilder11" /
csv110 3
,113 4
IEnumerable115 @
<11@ A
string11A G
?11G H
>11H I
fields11J P
)11P Q
{22 
csv33 
.33 

AppendJoin33 
(33 
$char33 
,33 
fields33 "
.33" #
Select33# )
(33) *
Field33* /
)33/ 0
)330 1
;331 2
csv44 
.44 
Append44 
(44 
$str44 
)44 
;44 
}55 
public88 

static88 
string88 
Field88 
(88 
string88 %
?88% &
value88' ,
)88, -
{99 
if:: 

(:: 
string:: 
.:: 
IsNullOrEmpty::  
(::  !
value::! &
)::& '
)::' (
{;; 	
return<< 
string<< 
.<< 
Empty<< 
;<<  
}== 	
ifAA 

(AA 
valueAA 
[AA 
$numAA 
]AA 
isAA 
$charAA 
orAA 
$charAA "
orAA# %
$charAA& )
orAA* ,
$charAA- 0
orAA1 3
$charAA4 8
orAA9 ;
$charAA< @
)AA@ A
{BB 	
valueCC 
=CC 
$strCC 
+CC 
valueCC 
;CC  
}DD 	
returnFF 
valueFF 
.FF 
AsSpanFF 
(FF 
)FF 
.FF 

IndexOfAnyFF (
(FF( )
$strFF) 2
)FF2 3
>=FF4 6
$numFF7 8
?GG 
$strGG 
+GG 
valueGG 
.GG 
ReplaceGG "
(GG" #
$strGG# '
,GG' (
$strGG) /
,GG/ 0
StringComparisonGG1 A
.GGA B
OrdinalGGB I
)GGI J
+GGK L
$strGGM Q
:HH 
valueHH 
;HH 
}II 
}JJ Ú
c/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Exceptions/AppException.cs
	namespace 	
TaskManagement
 
. 
Api 
. 

Exceptions '
;' (
public 
abstract 
class 
AppException "
:# $
	Exception% .
{		 
	protected

 
AppException

 
(

 
string

 !
message

" )
,

) *
int

+ .

statusCode

/ 9
,

9 :
string

; A
title

B G
)

G H
: 	
base
 
( 
message 
) 
{ 

StatusCode 
= 

statusCode 
;  
Title 
= 
title 
; 
} 
public 

int 

StatusCode 
{ 
get 
;  
}! "
public 

string 
Title 
{ 
get 
; 
}  
} 
public 
sealed 
class 
NotFoundException %
(% &
string& ,
message- 4
)4 5
: 
AppException 
( 
message 
, 
StatusCodes '
.' (
Status404NotFound( 9
,9 :
$str; O
)O P
;P Q
public 
sealed 
class 
BadRequestException '
(' (
string( .
message/ 6
)6 7
: 
AppException 
( 
message 
, 
StatusCodes '
.' (
Status400BadRequest( ;
,; <
$str= J
)J K
;K L
public 
sealed 
class 
ConflictException %
(% &
string& ,
message- 4
)4 5
: 
AppException 
( 
message 
, 
StatusCodes '
.' (
Status409Conflict( 9
,9 :
$str; E
)E F
;F G
public 
sealed 
class !
UnauthorizedException )
() *
string* 0
message1 8
)8 9
:   
AppException   
(   
message   
,   
StatusCodes   '
.  ' (!
Status401Unauthorized  ( =
,  = >
$str  ? M
)  M N
;  N O
public"" 
sealed"" 
class"" 
ForbiddenException"" &
(""& '
string""' -
message"". 5
)""5 6
:## 
AppException## 
(## 
message## 
,## 
StatusCodes## '
.##' (
Status403Forbidden##( :
,##: ;
$str##< G
)##G H
;##H I‡
Y/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Entities/User.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Entities %
;% &
public 
class 
User 
: 

BaseEntity 
{ 
public 

string 
FullName 
{ 
get  
;  !
set" %
;% &
}' (
=) *
string+ 1
.1 2
Empty2 7
;7 8
public 

string 
Email 
{ 
get 
; 
set "
;" #
}$ %
=& '
string( .
.. /
Empty/ 4
;4 5
public

 

string

 
PasswordHash

 
{

  
get

! $
;

$ %
set

& )
;

) *
}

+ ,
=

- .
string

/ 5
.

5 6
Empty

6 ;
;

; <
public 

UserRole 
Role 
{ 
get 
; 
set  #
;# $
}% &
=' (
UserRole) 1
.1 2
User2 6
;6 7
public 

int 
TokenVersion 
{ 
get !
;! "
set# &
;& '
}( )
public 

ICollection 
< 
TaskItem 
>  
AssignedTasks! .
{/ 0
get1 4
;4 5
set6 9
;9 :
}; <
== >
[? @
]@ A
;A B
public 

ICollection 
< 
TaskItem 
>  
CreatedTasks! -
{. /
get0 3
;3 4
set5 8
;8 9
}: ;
=< =
[> ?
]? @
;@ A
} ñ
]/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Entities/TaskItem.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Entities %
;% &
public 
class 
TaskItem 
: 

BaseEntity "
{ 
public 

string 
Title 
{ 
get 
; 
set "
;" #
}$ %
=& '
string( .
.. /
Empty/ 4
;4 5
public 

string 
? 
Description 
{  
get! $
;$ %
set& )
;) *
}+ ,
public

 

TaskItemStatus

 
Status

  
{

! "
get

# &
;

& '
set

( +
;

+ ,
}

- .
=

/ 0
TaskItemStatus

1 ?
.

? @
Pending

@ G
;

G H
public 

TaskPriority 
Priority  
{! "
get# &
;& '
set( +
;+ ,
}- .
=/ 0
TaskPriority1 =
.= >
Medium> D
;D E
public 

DateTime 
? 
DueDate 
{ 
get "
;" #
set$ '
;' (
}) *
public 

int 
? 

CategoryId 
{ 
get  
;  !
set" %
;% &
}' (
public 

Category 
? 
Category 
{ 
get  #
;# $
set% (
;( )
}* +
public 

int 
? 
AssignedToUserId  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 

User 
? 
AssignedToUser 
{  !
get" %
;% &
set' *
;* +
}, -
public 

int 
? 
CreatedByUserId 
{  !
get" %
;% &
set' *
;* +
}, -
public!! 

User!! 
?!! 
CreatedByUser!! 
{!!  
get!!! $
;!!$ %
set!!& )
;!!) *
}!!+ ,
public$$ 

DateTime$$ 
?$$ 
CompletedAt$$  
{$$! "
get$$# &
;$$& '
set$$( +
;$$+ ,
}$$- .
public++ 

int++ 
Revision++ 
{++ 
get++ 
;++ 
set++ "
;++" #
}++$ %
public-- 

ICollection-- 
<-- 
ActivityLog-- "
>--" #

Activities--$ .
{--/ 0
get--1 4
;--4 5
set--6 9
;--9 :
}--; <
=--= >
[--? @
]--@ A
;--A B
}.. á
Z/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Entities/Enums.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Entities %
;% &
public 
enum 
UserRole 
{ 
User 
=	 

$num 
, 
Admin 	
=
 
$num 
, 
} 
public		 
enum		 
TaskItemStatus		 
{

 
Pending 
= 
$num 
, 

InProgress 
= 
$num 
, 
	Completed 
= 
$num 
, 
} 
public 
enum 
TaskPriority 
{ 
Low 
= 	
$num
 
, 
Medium 

= 
$num 
, 
High 
=	 

$num 
, 
Critical 
= 
$num 
, 
} 
public 
enum 
ActivityAction 
{ 
Created 
= 
$num 
, 
Updated 
= 
$num 
, 
StatusChanged 
= 
$num 
, 
Assigned 
= 
$num 
, 
Deleted 
= 
$num 
, 
} à
]/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Entities/Category.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Entities %
;% &
public 
class 
Category 
: 

BaseEntity "
{ 
public 

string 
Name 
{ 
get 
; 
set !
;! "
}# $
=% &
string' -
.- .
Empty. 3
;3 4
public 

string 
? 
Description 
{  
get! $
;$ %
set& )
;) *
}+ ,
public		 

ICollection		 
<		 
TaskItem		 
>		  
Tasks		! &
{		' (
get		) ,
;		, -
set		. 1
;		1 2
}		3 4
=		5 6
[		7 8
]		8 9
;		9 :
}

 ¸
_/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Entities/BaseEntity.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Entities %
;% &
public 
abstract 
class 

BaseEntity  
{ 
public		 

int		 
Id		 
{		 
get		 
;		 
set		 
;		 
}		 
public 

DateTime 
	CreatedAt 
{ 
get  #
;# $
set% (
;( )
}* +
public 

DateTime 
? 
	UpdatedAt 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 

bool 
	IsDeleted 
{ 
get 
;  
set! $
;$ %
}& '
public 

DateTime 
? 
	DeletedAt 
{  
get! $
;$ %
set& )
;) *
}+ ,
} ñ
`/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Entities/ActivityLog.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Entities %
;% &
public 
class 
ActivityLog 
{ 
public		 

long		 
Id		 
{		 
get		 
;		 
set		 
;		 
}		  
public 

int 

TaskItemId 
{ 
get 
;  
set! $
;$ %
}& '
public 

TaskItem 
? 
TaskItem 
{ 
get  #
;# $
set% (
;( )
}* +
public 

int 
? 
UserId 
{ 
get 
; 
set !
;! "
}# $
public 

User 
? 
User 
{ 
get 
; 
set  
;  !
}" #
public 

ActivityAction 
Action  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 

string 
Details 
{ 
get 
;  
set! $
;$ %
}& '
=( )
string* 0
.0 1
Empty1 6
;6 7
public 

DateTime 
	CreatedAt 
{ 
get  #
;# $
set% (
;( )
}* +
} Ω
c/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/DTOs/Users/UserRequests.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
DTOs !
.! "
Users" '
;' (
public 
sealed 
record  
UpdateProfileRequest )
{ 
[ 
Required 
] 
[ 
StringLength 
( 
$num 
, 
MinimumLength $
=% &
$num' (
)( )
]) *
public		 

string		 
FullName		 
{		 
get		  
;		  !
init		" &
;		& '
}		( )
=		* +
string		, 2
.		2 3
Empty		3 8
;		8 9
}

 
public 
sealed 
record !
ChangePasswordRequest *
{ 
[ 
Required 
] 
[ 
StringLength 
( 
$num 
) 
] 
public 

string 
CurrentPassword !
{" #
get$ '
;' (
init) -
;- .
}/ 0
=1 2
string3 9
.9 :
Empty: ?
;? @
[ 
Required 
] 
[ 
StringLength 
( 
$num 
, 
MinimumLength #
=$ %
$num& '
,' (
ErrorMessage) 5
=6 7
$str8 g
)g h
]h i
[ 
RegularExpression 
( 
$str -
,- .
ErrorMessage 
= 
$str c
)c d
]d e
public 

string 
NewPassword 
{ 
get  #
;# $
init% )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
} ∑
^/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/DTOs/Users/UserDto.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
DTOs !
.! "
Users" '
;' (
public 
sealed 
record 
UserDto 
( 
int  
Id! #
,# $
string% +
FullName, 4
,4 5
string6 <
Email= B
,B C
stringD J
RoleK O
,O P
DateTimeQ Y
	CreatedAtZ c
)c d
{ 
public 

static 
UserDto 

FromEntity $
($ %
User% )
user* .
). /
{		 !
ArgumentNullException

 
.

 
ThrowIfNull

 )
(

) *
user

* .
)

. /
;

/ 0
return 
new 
UserDto 
( 
user 
.  
Id  "
," #
user$ (
.( )
FullName) 1
,1 2
user3 7
.7 8
Email8 =
,= >
user? C
.C D
RoleD H
.H I
ToStringI Q
(Q R
)R S
,S T
userU Y
.Y Z
	CreatedAtZ c
)c d
;d e
} 
} ÀL
c/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/DTOs/Tasks/TaskRequests.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
DTOs !
.! "
Tasks" '
;' (
public 
sealed 
record 
CreateTaskRequest &
{ 
[		 
Required		 
]		 
[

 
StringLength

 
(

 
$num

 
,

 
MinimumLength

 $
=

% &
$num

' (
)

( )
]

) *
public 

string 
Title 
{ 
get 
; 
init #
;# $
}% &
=' (
string) /
./ 0
Empty0 5
;5 6
[ 
StringLength 
( 
$num 
) 
] 
public 

string 
? 
Description 
{  
get! $
;$ %
init& *
;* +
}, -
[ 
EnumDataType 
( 
typeof 
( 
TaskPriority %
)% &
)& '
]' (
public 

TaskPriority 
Priority  
{! "
get# &
;& '
init( ,
;, -
}. /
=0 1
TaskPriority2 >
.> ?
Medium? E
;E F
public 

DateTime 
? 
DueDate 
{ 
get "
;" #
init$ (
;( )
}* +
[ 
Range 

(
 
$num 
, 
int 
. 
MaxValue 
) 
] 
public 

int 
? 

CategoryId 
{ 
get  
;  !
init" &
;& '
}( )
[ 
Range 

(
 
$num 
, 
int 
. 
MaxValue 
) 
] 
public 

int 
? 
AssignedToUserId  
{! "
get# &
;& '
init( ,
;, -
}. /
} 
public 
sealed 
record 
UpdateTaskRequest &
{ 
[ 
Required 
] 
[   
StringLength   
(   
$num   
,   
MinimumLength   $
=  % &
$num  ' (
)  ( )
]  ) *
public!! 

string!! 
Title!! 
{!! 
get!! 
;!! 
init!! #
;!!# $
}!!% &
=!!' (
string!!) /
.!!/ 0
Empty!!0 5
;!!5 6
[## 
StringLength## 
(## 
$num## 
)## 
]## 
public$$ 

string$$ 
?$$ 
Description$$ 
{$$  
get$$! $
;$$$ %
init$$& *
;$$* +
}$$, -
[(( 
JsonRequired(( 
](( 
[)) 
EnumDataType)) 
()) 
typeof)) 
()) 
TaskItemStatus)) '
)))' (
)))( )
]))) *
public** 

TaskItemStatus** 
Status**  
{**! "
get**# &
;**& '
init**( ,
;**, -
}**. /
[,, 
JsonRequired,, 
],, 
[-- 
EnumDataType-- 
(-- 
typeof-- 
(-- 
TaskPriority-- %
)--% &
)--& '
]--' (
public.. 

TaskPriority.. 
Priority..  
{..! "
get..# &
;..& '
init..( ,
;.., -
}... /
public00 

DateTime00 
?00 
DueDate00 
{00 
get00 "
;00" #
init00$ (
;00( )
}00* +
[22 
Range22 

(22
 
$num22 
,22 
int22 
.22 
MaxValue22 
)22 
]22 
public33 

int33 
?33 

CategoryId33 
{33 
get33  
;33  !
init33" &
;33& '
}33( )
[55 
Range55 

(55
 
$num55 
,55 
int55 
.55 
MaxValue55 
)55 
]55 
public66 

int66 
?66 
AssignedToUserId66  
{66! "
get66# &
;66& '
init66( ,
;66, -
}66. /
}77 
public99 
sealed99 
record99 #
UpdateTaskStatusRequest99 ,
{:: 
[;; 
Required;; 
];; 
[<< 
EnumDataType<< 
(<< 
typeof<< 
(<< 
TaskItemStatus<< '
)<<' (
)<<( )
]<<) *
public== 

TaskItemStatus== 
?== 
Status== !
{==" #
get==$ '
;==' (
init==) -
;==- .
}==/ 0
}>> 
public@@ 
enum@@ 
TaskSortField@@ 
{AA 
	CreatedAtBB 
=BB 
$numBB 
,BB 
DueDateCC 
=CC 
$numCC 
,CC 
PriorityDD 
=DD 
$numDD 
,DD 
TitleEE 	
=EE
 
$numEE 
,EE 
StatusFF 

=FF 
$numFF 
,FF 
}GG 
publicII 
enumII 
SortDirectionII 
{JJ 
DescKK 
=KK	 

$numKK 
,KK 
AscLL 
=LL 	
$numLL
 
,LL 
}MM 
publicPP 
sealedPP 
recordPP 
	TaskQueryPP 
{QQ 
[SS 
StringLengthSS 
(SS 
$numSS 
)SS 
]SS 
publicTT 

stringTT 
?TT 
SearchTT 
{TT 
getTT 
;TT  
initTT! %
;TT% &
}TT' (
[VV 
EnumDataTypeVV 
(VV 
typeofVV 
(VV 
TaskItemStatusVV '
)VV' (
)VV( )
]VV) *
publicWW 

TaskItemStatusWW 
?WW 
StatusWW !
{WW" #
getWW$ '
;WW' (
initWW) -
;WW- .
}WW/ 0
[YY 
EnumDataTypeYY 
(YY 
typeofYY 
(YY 
TaskPriorityYY %
)YY% &
)YY& '
]YY' (
publicZZ 

TaskPriorityZZ 
?ZZ 
PriorityZZ !
{ZZ" #
getZZ$ '
;ZZ' (
initZZ) -
;ZZ- .
}ZZ/ 0
[\\ 
Range\\ 

(\\
 
$num\\ 
,\\ 
int\\ 
.\\ 
MaxValue\\ 
)\\ 
]\\ 
public]] 

int]] 
?]] 

CategoryId]] 
{]] 
get]]  
;]]  !
init]]" &
;]]& '
}]]( )
[`` 
Range`` 

(``
 
$num`` 
,`` 
int`` 
.`` 
MaxValue`` 
)`` 
]`` 
publicaa 

intaa 
?aa 
AssignedToUserIdaa  
{aa! "
getaa# &
;aa& '
initaa( ,
;aa, -
}aa. /
publiccc 

DateTimecc 
?cc 
DueFromcc 
{cc 
getcc "
;cc" #
initcc$ (
;cc( )
}cc* +
publicee 

DateTimeee 
?ee 
DueToee 
{ee 
getee  
;ee  !
initee" &
;ee& '
}ee( )
publichh 

boolhh 
?hh 
Overduehh 
{hh 
gethh 
;hh 
inithh  $
;hh$ %
}hh& '
[jj 
EnumDataTypejj 
(jj 
typeofjj 
(jj 
TaskSortFieldjj &
)jj& '
)jj' (
]jj( )
publickk 

TaskSortFieldkk 
SortBykk 
{kk  !
getkk" %
;kk% &
initkk' +
;kk+ ,
}kk- .
=kk/ 0
TaskSortFieldkk1 >
.kk> ?
	CreatedAtkk? H
;kkH I
[mm 
EnumDataTypemm 
(mm 
typeofmm 
(mm 
SortDirectionmm &
)mm& '
)mm' (
]mm( )
publicnn 

SortDirectionnn 
SortDirectionnn &
{nn' (
getnn) ,
;nn, -
initnn. 2
;nn2 3
}nn4 5
=nn6 7
SortDirectionnn8 E
.nnE F
DescnnF J
;nnJ K
[pp 
Rangepp 

(pp
 
$numpp 
,pp 
$numpp 
)pp 
]pp 
publicqq 

intqq 
Pageqq 
{qq 
getqq 
;qq 
initqq 
;qq  
}qq! "
=qq# $
$numqq% &
;qq& '
[ss 
Rangess 

(ss
 
$numss 
,ss 
$numss 
)ss 
]ss 
publictt 

inttt 
PageSizett 
{tt 
gettt 
;tt 
inittt #
;tt# $
}tt% &
=tt' (
$numtt) +
;tt+ ,
}uu Î
_/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/DTOs/Tasks/TaskDtos.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
DTOs !
.! "
Tasks" '
;' (
public 
sealed 
record 
UserSummaryDto #
(# $
int$ '
Id( *
,* +
string, 2
FullName3 ;
,; <
string= C
EmailD I
)I J
;J K
public 
sealed 
record 
CategorySummaryDto '
(' (
int( +
Id, .
,. /
string0 6
Name7 ;
); <
;< =
public		 
sealed		 
record		 
TaskDto		 
(		 
int

 
Id

 

,


 
string 

Title 
, 
string 

?
 
Description 
, 
string 

Status 
, 
string 

Priority 
, 
DateTime 
? 
DueDate 
, 
bool 
	IsOverdue	 
, 
CategorySummaryDto 
? 
Category  
,  !
UserSummaryDto 
? 

AssignedTo 
, 
UserSummaryDto 
? 
	CreatedBy 
, 
DateTime 
	CreatedAt 
, 
DateTime 
? 
	UpdatedAt 
, 
DateTime 
? 
CompletedAt 
, 
TaskPermissionsDto 
Permissions "
)" #
;# $
public 
sealed 
record 
TaskPermissionsDto '
(' (
bool( ,
CanEdit- 4
,4 5
bool6 :
CanChangeStatus; J
,J K
boolL P
	CanDeleteQ Z
)Z [
;[ \
public 
sealed 
record 
ActivityDto  
(  !
long! %
Id& (
,( )
string* 0
Action1 7
,7 8
string9 ?
Details@ G
,G H
UserSummaryDtoI W
?W X
UserY ]
,] ^
DateTime_ g
	CreatedAth q
)q r
;r s
public 
sealed 
record 

TaskExport 
(  
IReadOnlyList  -
<- .
TaskDto. 5
>5 6
Tasks7 <
,< =
bool> B
	TruncatedC L
)L M
;M N¸
g/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/DTOs/Dashboard/OverviewDtos.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
DTOs !
.! "
	Dashboard" +
;+ ,
public		 
sealed		 
record		 
AdminOverviewDto		 %
(		% &
UserCountsDto

 
Users

 
,

 
int 
UnassignedOpen 
, 
IReadOnlyList 
< 
WorkloadDto 
> 
Workload '
,' (
IReadOnlyList 
< 
RecentActivityDto #
># $
RecentActivity% 3
)3 4
;4 5
public 
sealed 
record 
UserCountsDto "
(" #
int# &
Total' ,
,, -
int. 1
Admins2 8
,8 9
int: =
Users> C
,C D
intE H
NewLast7DaysI U
)U V
;V W
public 
sealed 
record 
WorkloadDto  
(  !
int 
UserId 
, 
string 

FullName 
, 
int 
Open 
, 
int 

InProgress 
, 
int 
Overdue 
, 
int 
CompletedLast7Days 
) 
; 
public 
sealed 
record 
RecentActivityDto &
(& '
long 
Id	 
, 
int 
TaskId 
, 
string 

	TaskTitle 
, 
string   

Action   
,   
string!! 

Details!! 
,!! 
UserSummaryDto"" 
?"" 
User"" 
,"" 
DateTime## 
	CreatedAt## 
)## 
;## 
public)) 
sealed)) 
record)) 
MyOverviewDto)) "
())" #
int** 
AssignedToMeOpen** 
,** 
int++ 
CreatedByMeOpen++ 
,++ 
int,, 
CompletedLast7Days,, 
,,, 
IReadOnlyList-- 
<-- 
UpNextTaskDto-- 
>--  
UpNext--! '
,--' (
IReadOnlyList.. 
<.. 
RecentActivityDto.. #
>..# $
RecentActivity..% 3
)..3 4
;..4 5
public11 
sealed11 
record11 
UpNextTaskDto11 "
(11" #
int22 
Id22 

,22
 
string33 

Title33 
,33 
string44 

Status44 
,44 
string55 

Priority55 
,55 
DateTime66 
?66 
DueDate66 
,66 
bool77 
	IsOverdue77	 
)77 
;77 π
l/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/DTOs/Dashboard/DashboardStatsDto.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
DTOs !
.! "
	Dashboard" +
;+ ,
public 
sealed 
record 
DashboardStatsDto &
(& '
string 

Scope 
, 
int		 
Total		 
,		 
int

 
Pending

 
,

 
int 

InProgress 
, 
int 
	Completed 
, 
int 
Overdue 
, 
int 
DueToday 
, 
int 
DueThisWeek 
, 
double 

CompletionRate 
, 
IReadOnlyDictionary 
< 
string 
, 
int  #
># $

ByPriority% /
,/ 0
IReadOnlyList 
< 
CategoryCountDto "
>" #

ByCategory$ .
). /
;/ 0
public 
sealed 
record 
CategoryCountDto %
(% &
int& )
?) *

CategoryId+ 5
,5 6
string7 =
Name> B
,B C
intD G
CountH M
)M N
;N Oû
c/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/DTOs/Common/PagedResult.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
DTOs !
.! "
Common" (
;( )
public 
sealed 
record 
PagedResult  
<  !
T! "
>" #
(# $
IReadOnlyList$ 1
<1 2
T2 3
>3 4
Items5 :
,: ;
int< ?
Page@ D
,D E
intF I
PageSizeJ R
,R S
intT W

TotalCountX b
)b c
{ 
public 

int 

TotalPages 
=> 
PageSize %
==& (
$num) *
?+ ,
$num- .
:/ 0
(1 2
int2 5
)5 6
Math6 :
.: ;
Ceiling; B
(B C

TotalCountC M
/N O
(P Q
doubleQ W
)W X
PageSizeX `
)` a
;a b
public 

bool 
HasNextPage 
=> 
Page #
<$ %

TotalPages& 0
;0 1
public

 

bool

 
HasPreviousPage

 
=>

  "
Page

# '
>

( )
$num

* +
;

+ ,
} ´
h/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/DTOs/Categories/CategoryDtos.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
DTOs !
.! "

Categories" ,
;, -
public 
sealed 
record 
CategoryDto  
(  !
int! $
Id% '
,' (
string) /
Name0 4
,4 5
string6 <
?< =
Description> I
)I J
;J K
public 
sealed 
record 
SaveCategoryRequest (
{ 
public		 

const		 
int		 
NameMinLength		 "
=		# $
$num		% &
;		& '
public

 

const

 
int

 
NameMaxLength

 "
=

# $
$num

% (
;

( )
[ 
Required 
] 
[ 
StringLength 
( 
NameMaxLength 
,  
MinimumLength! .
=/ 0
NameMinLength1 >
)> ?
]? @
public 

string 
Name 
{ 
get 
; 
init "
;" #
}$ %
=& '
string( .
.. /
Empty/ 4
;4 5
[ 
StringLength 
( 
$num 
) 
] 
public 

string 
? 
Description 
{  
get! $
;$ %
init& *
;* +
}, -
} Ì
e/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/DTOs/Auth/RegisterRequest.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
DTOs !
.! "
Auth" &
;& '
public 
sealed 
record 
RegisterRequest $
{ 
[ 
Required 
] 
[ 
StringLength 
( 
$num 
, 
MinimumLength $
=% &
$num' (
)( )
]) *
public		 

string		 
FullName		 
{		 
get		  
;		  !
init		" &
;		& '
}		( )
=		* +
string		, 2
.		2 3
Empty		3 8
;		8 9
[ 
Required 
] 
[ 
EmailAddress 
] 
[ 
StringLength 
( 
$num 
) 
] 
public 

string 
Email 
{ 
get 
; 
init #
;# $
}% &
=' (
string) /
./ 0
Empty0 5
;5 6
[ 
Required 
] 
[ 
StringLength 
( 
$num 
, 
MinimumLength #
=$ %
$num& '
,' (
ErrorMessage) 5
=6 7
$str8 g
)g h
]h i
[ 
RegularExpression 
( 
$str -
,- .
ErrorMessage 
= 
$str c
)c d
]d e
public 

string 
Password 
{ 
get  
;  !
init" &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
} Ô	
b/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/DTOs/Auth/LoginRequest.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
DTOs !
.! "
Auth" &
;& '
public 
sealed 
record 
LoginRequest !
{ 
public 

const 
int 
MaxPasswordLength &
=' (
$num) ,
;, -
[

 
Required

 
]

 
[ 
EmailAddress 
] 
public 

string 
Email 
{ 
get 
; 
init #
;# $
}% &
=' (
string) /
./ 0
Empty0 5
;5 6
[ 
Required 
] 
[ 
StringLength 
( 
MaxPasswordLength #
)# $
]$ %
public 

string 
Password 
{ 
get  
;  !
init" &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
} £
b/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/DTOs/Auth/AuthResponse.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
DTOs !
.! "
Auth" &
;& '
public 
sealed 
record 
AuthResponse !
(! "
string" (
Token) .
,. /
DateTime0 8
ExpiresAtUtc9 E
,E F
UserDtoG N
UserO S
)S T
;T UŸ
z/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Data/Migrations/20261216170506_AddTaskRevision.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Data !
.! "

Migrations" ,
{ 
public 

partial 
class 
AddTaskRevision (
:) *
	Migration+ 4
{		 
	protected 
override 
void 
Up  "
(" #
MigrationBuilder# 3
migrationBuilder4 D
)D E
{ 	!
ArgumentNullException !
.! "
ThrowIfNull" -
(- .
migrationBuilder. >
)> ?
;? @
migrationBuilder 
. 
	AddColumn &
<& '
int' *
>* +
(+ ,
name 
: 
$str  
,  !
table 
: 
$str 
, 
type 
: 
$str 
, 
nullable 
: 
false 
,  
defaultValue 
: 
$num 
)  
;  !
} 	
	protected 
override 
void 
Down  $
($ %
MigrationBuilder% 5
migrationBuilder6 F
)F G
{ 	!
ArgumentNullException !
.! "
ThrowIfNull" -
(- .
migrationBuilder. >
)> ?
;? @
migrationBuilder 
. 

DropColumn '
(' (
name 
: 
$str  
,  !
table 
: 
$str 
) 
;  
} 	
}   
}!! å;
â/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Data/Migrations/20261213130432_AddTaskActivityAndTokenVersion.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Data !
.! "

Migrations" ,
{ 
public		 

partial		 
class		 *
AddTaskActivityAndTokenVersion		 7
:		8 9
	Migration		: C
{

 
	protected 
override 
void 
Up  "
(" #
MigrationBuilder# 3
migrationBuilder4 D
)D E
{ 	!
ArgumentNullException !
.! "
ThrowIfNull" -
(- .
migrationBuilder. >
)> ?
;? @
migrationBuilder 
. 
	AddColumn &
<& '
int' *
>* +
(+ ,
name 
: 
$str $
,$ %
table 
: 
$str 
, 
type 
: 
$str 
, 
nullable 
: 
false 
,  
defaultValue 
: 
$num 
)  
;  !
migrationBuilder 
. 
	AddColumn &
<& '
DateTime' /
>/ 0
(0 1
name 
: 
$str #
,# $
table 
: 
$str 
, 
type 
: 
$str !
,! "
nullable 
: 
true 
) 
;  
migrationBuilder 
. 
CreateTable (
(( )
name 
: 
$str $
,$ %
columns 
: 
table 
=> !
new" %
{   
Id!! 
=!! 
table!! 
.!! 
Column!! %
<!!% &
long!!& *
>!!* +
(!!+ ,
type!!, 0
:!!0 1
$str!!2 :
,!!: ;
nullable!!< D
:!!D E
false!!F K
)!!K L
."" 

Annotation"" #
(""# $
$str""$ 8
,""8 9
$str"": @
)""@ A
,""A B

TaskItemId## 
=##  
table##! &
.##& '
Column##' -
<##- .
int##. 1
>##1 2
(##2 3
type##3 7
:##7 8
$str##9 >
,##> ?
nullable##@ H
:##H I
false##J O
)##O P
,##P Q
UserId$$ 
=$$ 
table$$ "
.$$" #
Column$$# )
<$$) *
int$$* -
>$$- .
($$. /
type$$/ 3
:$$3 4
$str$$5 :
,$$: ;
nullable$$< D
:$$D E
true$$F J
)$$J K
,$$K L
Action%% 
=%% 
table%% "
.%%" #
Column%%# )
<%%) *
string%%* 0
>%%0 1
(%%1 2
type%%2 6
:%%6 7
$str%%8 F
,%%F G
	maxLength%%H Q
:%%Q R
$num%%S U
,%%U V
nullable%%W _
:%%_ `
false%%a f
)%%f g
,%%g h
Details&& 
=&& 
table&& #
.&&# $
Column&&$ *
<&&* +
string&&+ 1
>&&1 2
(&&2 3
type&&3 7
:&&7 8
$str&&9 I
,&&I J
	maxLength&&K T
:&&T U
$num&&V Z
,&&Z [
nullable&&\ d
:&&d e
false&&f k
)&&k l
,&&l m
	CreatedAt'' 
='' 
table''  %
.''% &
Column''& ,
<'', -
DateTime''- 5
>''5 6
(''6 7
type''7 ;
:''; <
$str''= H
,''H I
nullable''J R
:''R S
false''T Y
)''Y Z
}(( 
,(( 
constraints)) 
:)) 
table)) "
=>))# %
{** 
table++ 
.++ 

PrimaryKey++ $
(++$ %
$str++% 6
,++6 7
x++8 9
=>++: <
x++= >
.++> ?
Id++? A
)++A B
;++B C
table,, 
.,, 

ForeignKey,, $
(,,$ %
name-- 
:-- 
$str-- @
,--@ A
column.. 
:.. 
x..  !
=>.." $
x..% &
...& '

TaskItemId..' 1
,..1 2
principalTable// &
://& '
$str//( /
,/// 0
principalColumn00 '
:00' (
$str00) -
)00- .
;00. /
table11 
.11 

ForeignKey11 $
(11$ %
name22 
:22 
$str22 <
,22< =
column33 
:33 
x33  !
=>33" $
x33% &
.33& '
UserId33' -
,33- .
principalTable44 &
:44& '
$str44( /
,44/ 0
principalColumn55 '
:55' (
$str55) -
)55- .
;55. /
}66 
)66 
;66 
migrationBuilder88 
.88 
CreateIndex88 (
(88( )
name99 
:99 
$str99 (
,99( )
table:: 
::: 
$str:: 
,:: 
column;; 
:;; 
$str;; !
);;! "
;;;" #
migrationBuilder== 
.== 
CreateIndex== (
(==( )
name>> 
:>> 
$str>> <
,>>< =
table?? 
:?? 
$str?? %
,??% &
columns@@ 
:@@ 
new@@ 
[@@ 
]@@ 
{@@  
$str@@! -
,@@- .
$str@@/ :
}@@; <
)@@< =
;@@= >
migrationBuilderBB 
.BB 
CreateIndexBB (
(BB( )
nameCC 
:CC 
$strCC .
,CC. /
tableDD 
:DD 
$strDD %
,DD% &
columnEE 
:EE 
$strEE  
)EE  !
;EE! "
}FF 	
	protectedII 
overrideII 
voidII 
DownII  $
(II$ %
MigrationBuilderII% 5
migrationBuilderII6 F
)IIF G
{JJ 	!
ArgumentNullExceptionKK !
.KK! "
ThrowIfNullKK" -
(KK- .
migrationBuilderKK. >
)KK> ?
;KK? @
migrationBuilderMM 
.MM 
	DropTableMM &
(MM& '
nameNN 
:NN 
$strNN $
)NN$ %
;NN% &
migrationBuilderPP 
.PP 
	DropIndexPP &
(PP& '
nameQQ 
:QQ 
$strQQ (
,QQ( )
tableRR 
:RR 
$strRR 
)RR 
;RR  
migrationBuilderTT 
.TT 

DropColumnTT '
(TT' (
nameUU 
:UU 
$strUU $
,UU$ %
tableVV 
:VV 
$strVV 
)VV 
;VV  
migrationBuilderXX 
.XX 

DropColumnXX '
(XX' (
nameYY 
:YY 
$strYY #
,YY# $
tableZZ 
:ZZ 
$strZZ 
)ZZ 
;ZZ  
}[[ 	
}\\ 
}]] —,
é/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Data/Migrations/20261213100016_PreserveTaskForeignKeysOnSoftDelete.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Data !
.! "

Migrations" ,
{ 
public 

partial 
class /
#PreserveTaskForeignKeysOnSoftDelete <
:= >
	Migration? H
{		 
	protected 
override 
void 
Up  "
(" #
MigrationBuilder# 3
migrationBuilder4 D
)D E
{ 	!
ArgumentNullException !
.! "
ThrowIfNull" -
(- .
migrationBuilder. >
)> ?
;? @
migrationBuilder 
. 
DropForeignKey +
(+ ,
name 
: 
$str 6
,6 7
table 
: 
$str 
) 
;  
migrationBuilder 
. 
DropForeignKey +
(+ ,
name 
: 
$str 7
,7 8
table 
: 
$str 
) 
;  
migrationBuilder 
. 
DropForeignKey +
(+ ,
name 
: 
$str 6
,6 7
table 
: 
$str 
) 
;  
migrationBuilder 
. 
AddForeignKey *
(* +
name 
: 
$str 6
,6 7
table 
: 
$str 
, 
column 
: 
$str $
,$ %
principalTable 
: 
$str  ,
,, -
principalColumn   
:    
$str  ! %
)  % &
;  & '
migrationBuilder"" 
."" 
AddForeignKey"" *
(""* +
name## 
:## 
$str## 7
,##7 8
table$$ 
:$$ 
$str$$ 
,$$ 
column%% 
:%% 
$str%% *
,%%* +
principalTable&& 
:&& 
$str&&  '
,&&' (
principalColumn'' 
:''  
$str''! %
)''% &
;''& '
migrationBuilder)) 
.)) 
AddForeignKey)) *
())* +
name** 
:** 
$str** 6
,**6 7
table++ 
:++ 
$str++ 
,++ 
column,, 
:,, 
$str,, )
,,,) *
principalTable-- 
:-- 
$str--  '
,--' (
principalColumn.. 
:..  
$str..! %
)..% &
;..& '
}// 	
	protected22 
override22 
void22 
Down22  $
(22$ %
MigrationBuilder22% 5
migrationBuilder226 F
)22F G
{33 	!
ArgumentNullException44 !
.44! "
ThrowIfNull44" -
(44- .
migrationBuilder44. >
)44> ?
;44? @
migrationBuilder66 
.66 
DropForeignKey66 +
(66+ ,
name77 
:77 
$str77 6
,776 7
table88 
:88 
$str88 
)88 
;88  
migrationBuilder:: 
.:: 
DropForeignKey:: +
(::+ ,
name;; 
:;; 
$str;; 7
,;;7 8
table<< 
:<< 
$str<< 
)<< 
;<<  
migrationBuilder>> 
.>> 
DropForeignKey>> +
(>>+ ,
name?? 
:?? 
$str?? 6
,??6 7
table@@ 
:@@ 
$str@@ 
)@@ 
;@@  
migrationBuilderBB 
.BB 
AddForeignKeyBB *
(BB* +
nameCC 
:CC 
$strCC 6
,CC6 7
tableDD 
:DD 
$strDD 
,DD 
columnEE 
:EE 
$strEE $
,EE$ %
principalTableFF 
:FF 
$strFF  ,
,FF, -
principalColumnGG 
:GG  
$strGG! %
,GG% &
onDeleteHH 
:HH 
ReferentialActionHH +
.HH+ ,
RestrictHH, 4
)HH4 5
;HH5 6
migrationBuilderJJ 
.JJ 
AddForeignKeyJJ *
(JJ* +
nameKK 
:KK 
$strKK 7
,KK7 8
tableLL 
:LL 
$strLL 
,LL 
columnMM 
:MM 
$strMM *
,MM* +
principalTableNN 
:NN 
$strNN  '
,NN' (
principalColumnOO 
:OO  
$strOO! %
,OO% &
onDeletePP 
:PP 
ReferentialActionPP +
.PP+ ,
RestrictPP, 4
)PP4 5
;PP5 6
migrationBuilderRR 
.RR 
AddForeignKeyRR *
(RR* +
nameSS 
:SS 
$strSS 6
,SS6 7
tableTT 
:TT 
$strTT 
,TT 
columnUU 
:UU 
$strUU )
,UU) *
principalTableVV 
:VV 
$strVV  '
,VV' (
principalColumnWW 
:WW  
$strWW! %
,WW% &
onDeleteXX 
:XX 
ReferentialActionXX +
.XX+ ,
RestrictXX, 4
)XX4 5
;XX5 6
}YY 	
}ZZ 
}[[ ‹õ
x/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Data/Migrations/20261213083759_InitialCreate.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Data !
.! "

Migrations" ,
{		 
public 

partial 
class 
InitialCreate &
:' (
	Migration) 2
{ 
	protected 
override 
void 
Up  "
(" #
MigrationBuilder# 3
migrationBuilder4 D
)D E
{ 	!
ArgumentNullException !
.! "
ThrowIfNull" -
(- .
migrationBuilder. >
)> ?
;? @
migrationBuilder 
. 
CreateTable (
(( )
name 
: 
$str "
," #
columns 
: 
table 
=> !
new" %
{ 
Id 
= 
table 
. 
Column %
<% &
int& )
>) *
(* +
type+ /
:/ 0
$str1 6
,6 7
nullable8 @
:@ A
falseB G
)G H
. 

Annotation #
(# $
$str$ 8
,8 9
$str: @
)@ A
,A B
Name 
= 
table  
.  !
Column! '
<' (
string( .
>. /
(/ 0
type0 4
:4 5
$str6 E
,E F
	maxLengthG P
:P Q
$numR U
,U V
nullableW _
:_ `
falsea f
)f g
,g h
Description 
=  !
table" '
.' (
Column( .
<. /
string/ 5
>5 6
(6 7
type7 ;
:; <
$str= L
,L M
	maxLengthN W
:W X
$numY \
,\ ]
nullable^ f
:f g
trueh l
)l m
,m n
	CreatedAt 
= 
table  %
.% &
Column& ,
<, -
DateTime- 5
>5 6
(6 7
type7 ;
:; <
$str= H
,H I
nullableJ R
:R S
falseT Y
)Y Z
,Z [
	UpdatedAt 
= 
table  %
.% &
Column& ,
<, -
DateTime- 5
>5 6
(6 7
type7 ;
:; <
$str= H
,H I
nullableJ R
:R S
trueT X
)X Y
,Y Z
	IsDeleted 
= 
table  %
.% &
Column& ,
<, -
bool- 1
>1 2
(2 3
type3 7
:7 8
$str9 >
,> ?
nullable@ H
:H I
falseJ O
)O P
,P Q
	DeletedAt 
= 
table  %
.% &
Column& ,
<, -
DateTime- 5
>5 6
(6 7
type7 ;
:; <
$str= H
,H I
nullableJ R
:R S
trueT X
)X Y
} 
, 
constraints 
: 
table "
=># %
{   
table!! 
.!! 

PrimaryKey!! $
(!!$ %
$str!!% 4
,!!4 5
x!!6 7
=>!!8 :
x!!; <
.!!< =
Id!!= ?
)!!? @
;!!@ A
}"" 
)"" 
;"" 
migrationBuilder$$ 
.$$ 
CreateTable$$ (
($$( )
name%% 
:%% 
$str%% 
,%% 
columns&& 
:&& 
table&& 
=>&& !
new&&" %
{'' 
Id(( 
=(( 
table(( 
.(( 
Column(( %
<((% &
int((& )
>(() *
(((* +
type((+ /
:((/ 0
$str((1 6
,((6 7
nullable((8 @
:((@ A
false((B G
)((G H
.)) 

Annotation)) #
())# $
$str))$ 8
,))8 9
$str)): @
)))@ A
,))A B
FullName** 
=** 
table** $
.**$ %
Column**% +
<**+ ,
string**, 2
>**2 3
(**3 4
type**4 8
:**8 9
$str**: I
,**I J
	maxLength**K T
:**T U
$num**V Y
,**Y Z
nullable**[ c
:**c d
false**e j
)**j k
,**k l
Email++ 
=++ 
table++ !
.++! "
Column++" (
<++( )
string++) /
>++/ 0
(++0 1
type++1 5
:++5 6
$str++7 F
,++F G
	maxLength++H Q
:++Q R
$num++S V
,++V W
nullable++X `
:++` a
false++b g
)++g h
,++h i
PasswordHash,,  
=,,! "
table,,# (
.,,( )
Column,,) /
<,,/ 0
string,,0 6
>,,6 7
(,,7 8
type,,8 <
:,,< =
$str,,> M
,,,M N
	maxLength,,O X
:,,X Y
$num,,Z ]
,,,] ^
nullable,,_ g
:,,g h
false,,i n
),,n o
,,,o p
Role-- 
=-- 
table--  
.--  !
Column--! '
<--' (
string--( .
>--. /
(--/ 0
type--0 4
:--4 5
$str--6 D
,--D E
	maxLength--F O
:--O P
$num--Q S
,--S T
nullable--U ]
:--] ^
false--_ d
)--d e
,--e f
	CreatedAt.. 
=.. 
table..  %
...% &
Column..& ,
<.., -
DateTime..- 5
>..5 6
(..6 7
type..7 ;
:..; <
$str..= H
,..H I
nullable..J R
:..R S
false..T Y
)..Y Z
,..Z [
	UpdatedAt// 
=// 
table//  %
.//% &
Column//& ,
<//, -
DateTime//- 5
>//5 6
(//6 7
type//7 ;
://; <
$str//= H
,//H I
nullable//J R
://R S
true//T X
)//X Y
,//Y Z
	IsDeleted00 
=00 
table00  %
.00% &
Column00& ,
<00, -
bool00- 1
>001 2
(002 3
type003 7
:007 8
$str009 >
,00> ?
nullable00@ H
:00H I
false00J O
)00O P
,00P Q
	DeletedAt11 
=11 
table11  %
.11% &
Column11& ,
<11, -
DateTime11- 5
>115 6
(116 7
type117 ;
:11; <
$str11= H
,11H I
nullable11J R
:11R S
true11T X
)11X Y
}22 
,22 
constraints33 
:33 
table33 "
=>33# %
{44 
table55 
.55 

PrimaryKey55 $
(55$ %
$str55% /
,55/ 0
x551 2
=>553 5
x556 7
.557 8
Id558 :
)55: ;
;55; <
}66 
)66 
;66 
migrationBuilder88 
.88 
CreateTable88 (
(88( )
name99 
:99 
$str99 
,99 
columns:: 
::: 
table:: 
=>:: !
new::" %
{;; 
Id<< 
=<< 
table<< 
.<< 
Column<< %
<<<% &
int<<& )
><<) *
(<<* +
type<<+ /
:<</ 0
$str<<1 6
,<<6 7
nullable<<8 @
:<<@ A
false<<B G
)<<G H
.== 

Annotation== #
(==# $
$str==$ 8
,==8 9
$str==: @
)==@ A
,==A B
Title>> 
=>> 
table>> !
.>>! "
Column>>" (
<>>( )
string>>) /
>>>/ 0
(>>0 1
type>>1 5
:>>5 6
$str>>7 F
,>>F G
	maxLength>>H Q
:>>Q R
$num>>S V
,>>V W
nullable>>X `
:>>` a
false>>b g
)>>g h
,>>h i
Description?? 
=??  !
table??" '
.??' (
Column??( .
<??. /
string??/ 5
>??5 6
(??6 7
type??7 ;
:??; <
$str??= M
,??M N
	maxLength??O X
:??X Y
$num??Z ^
,??^ _
nullable??` h
:??h i
true??j n
)??n o
,??o p
Status@@ 
=@@ 
table@@ "
.@@" #
Column@@# )
<@@) *
string@@* 0
>@@0 1
(@@1 2
type@@2 6
:@@6 7
$str@@8 F
,@@F G
	maxLength@@H Q
:@@Q R
$num@@S U
,@@U V
nullable@@W _
:@@_ `
false@@a f
)@@f g
,@@g h
PriorityAA 
=AA 
tableAA $
.AA$ %
ColumnAA% +
<AA+ ,
stringAA, 2
>AA2 3
(AA3 4
typeAA4 8
:AA8 9
$strAA: H
,AAH I
	maxLengthAAJ S
:AAS T
$numAAU W
,AAW X
nullableAAY a
:AAa b
falseAAc h
)AAh i
,AAi j
DueDateBB 
=BB 
tableBB #
.BB# $
ColumnBB$ *
<BB* +
DateTimeBB+ 3
>BB3 4
(BB4 5
typeBB5 9
:BB9 :
$strBB; F
,BBF G
nullableBBH P
:BBP Q
trueBBR V
)BBV W
,BBW X

CategoryIdCC 
=CC  
tableCC! &
.CC& '
ColumnCC' -
<CC- .
intCC. 1
>CC1 2
(CC2 3
typeCC3 7
:CC7 8
$strCC9 >
,CC> ?
nullableCC@ H
:CCH I
trueCCJ N
)CCN O
,CCO P
AssignedToUserIdDD $
=DD% &
tableDD' ,
.DD, -
ColumnDD- 3
<DD3 4
intDD4 7
>DD7 8
(DD8 9
typeDD9 =
:DD= >
$strDD? D
,DDD E
nullableDDF N
:DDN O
trueDDP T
)DDT U
,DDU V
CreatedByUserIdEE #
=EE$ %
tableEE& +
.EE+ ,
ColumnEE, 2
<EE2 3
intEE3 6
>EE6 7
(EE7 8
typeEE8 <
:EE< =
$strEE> C
,EEC D
nullableEEE M
:EEM N
trueEEO S
)EES T
,EET U
	CreatedAtFF 
=FF 
tableFF  %
.FF% &
ColumnFF& ,
<FF, -
DateTimeFF- 5
>FF5 6
(FF6 7
typeFF7 ;
:FF; <
$strFF= H
,FFH I
nullableFFJ R
:FFR S
falseFFT Y
)FFY Z
,FFZ [
	UpdatedAtGG 
=GG 
tableGG  %
.GG% &
ColumnGG& ,
<GG, -
DateTimeGG- 5
>GG5 6
(GG6 7
typeGG7 ;
:GG; <
$strGG= H
,GGH I
nullableGGJ R
:GGR S
trueGGT X
)GGX Y
,GGY Z
	IsDeletedHH 
=HH 
tableHH  %
.HH% &
ColumnHH& ,
<HH, -
boolHH- 1
>HH1 2
(HH2 3
typeHH3 7
:HH7 8
$strHH9 >
,HH> ?
nullableHH@ H
:HHH I
falseHHJ O
)HHO P
,HHP Q
	DeletedAtII 
=II 
tableII  %
.II% &
ColumnII& ,
<II, -
DateTimeII- 5
>II5 6
(II6 7
typeII7 ;
:II; <
$strII= H
,IIH I
nullableIIJ R
:IIR S
trueIIT X
)IIX Y
}JJ 
,JJ 
constraintsKK 
:KK 
tableKK "
=>KK# %
{LL 
tableMM 
.MM 

PrimaryKeyMM $
(MM$ %
$strMM% /
,MM/ 0
xMM1 2
=>MM3 5
xMM6 7
.MM7 8
IdMM8 :
)MM: ;
;MM; <
tableNN 
.NN 

ForeignKeyNN $
(NN$ %
nameOO 
:OO 
$strOO >
,OO> ?
columnPP 
:PP 
xPP  !
=>PP" $
xPP% &
.PP& '

CategoryIdPP' 1
,PP1 2
principalTableQQ &
:QQ& '
$strQQ( 4
,QQ4 5
principalColumnRR '
:RR' (
$strRR) -
,RR- .
onDeleteSS  
:SS  !
ReferentialActionSS" 3
.SS3 4
RestrictSS4 <
)SS< =
;SS= >
tableTT 
.TT 

ForeignKeyTT $
(TT$ %
nameUU 
:UU 
$strUU ?
,UU? @
columnVV 
:VV 
xVV  !
=>VV" $
xVV% &
.VV& '
AssignedToUserIdVV' 7
,VV7 8
principalTableWW &
:WW& '
$strWW( /
,WW/ 0
principalColumnXX '
:XX' (
$strXX) -
,XX- .
onDeleteYY  
:YY  !
ReferentialActionYY" 3
.YY3 4
RestrictYY4 <
)YY< =
;YY= >
tableZZ 
.ZZ 

ForeignKeyZZ $
(ZZ$ %
name[[ 
:[[ 
$str[[ >
,[[> ?
column\\ 
:\\ 
x\\  !
=>\\" $
x\\% &
.\\& '
CreatedByUserId\\' 6
,\\6 7
principalTable]] &
:]]& '
$str]]( /
,]]/ 0
principalColumn^^ '
:^^' (
$str^^) -
,^^- .
onDelete__  
:__  !
ReferentialAction__" 3
.__3 4
Restrict__4 <
)__< =
;__= >
}`` 
)`` 
;`` 
migrationBuilderbb 
.bb 

InsertDatabb '
(bb' (
tablecc 
:cc 
$strcc #
,cc# $
columnsdd 
:dd 
newdd 
[dd 
]dd 
{dd  
$strdd! %
,dd% &
$strdd' 2
,dd2 3
$strdd4 ?
,dd? @
$strddA N
,ddN O
$strddP [
,dd[ \
$strdd] c
,ddc d
$strdde p
}ddq r
,ddr s
valuesee 
:ee 
newee 
objectee "
[ee" #
,ee# $
]ee$ %
{ff 
{gg 
$numgg 
,gg 
newgg 
DateTimegg %
(gg% &
$numgg& *
,gg* +
$numgg, -
,gg- .
$numgg/ 0
,gg0 1
$numgg2 3
,gg3 4
$numgg5 6
,gg6 7
$numgg8 9
,gg9 :
$numgg; <
,gg< =
DateTimeKindgg> J
.ggJ K
UtcggK N
)ggN O
,ggO P
nullggQ U
,ggU V
$strggW k
,ggk l
falseggm r
,ggr s
$strggt z
,ggz {
null	gg| Ä
}
ggÅ Ç
,
ggÇ É
{hh 
$numhh 
,hh 
newhh 
DateTimehh %
(hh% &
$numhh& *
,hh* +
$numhh, -
,hh- .
$numhh/ 0
,hh0 1
$numhh2 3
,hh3 4
$numhh5 6
,hh6 7
$numhh8 9
,hh9 :
$numhh; <
,hh< =
DateTimeKindhh> J
.hhJ K
UtchhK N
)hhN O
,hhO P
nullhhQ U
,hhU V
$strhhW g
,hhg h
falsehhi n
,hhn o
$strhhp z
,hhz {
null	hh| Ä
}
hhÅ Ç
,
hhÇ É
{ii 
$numii 
,ii 
newii 
DateTimeii %
(ii% &
$numii& *
,ii* +
$numii, -
,ii- .
$numii/ 0
,ii0 1
$numii2 3
,ii3 4
$numii5 6
,ii6 7
$numii8 9
,ii9 :
$numii; <
,ii< =
DateTimeKindii> J
.iiJ K
UtciiK N
)iiN O
,iiO P
nulliiQ U
,iiU V
$striiW q
,iiq r
falseiis x
,iix y
$str	iiz Å
,
iiÅ Ç
null
iiÉ á
}
iià â
}jj 
)jj 
;jj 
migrationBuilderll 
.ll 
CreateIndexll (
(ll( )
namemm 
:mm 
$strmm *
,mm* +
tablenn 
:nn 
$strnn #
,nn# $
columnoo 
:oo 
$stroo 
,oo 
uniquepp 
:pp 
truepp 
,pp 
filterqq 
:qq 
$strqq )
)qq) *
;qq* +
migrationBuilderss 
.ss 
CreateIndexss (
(ss( )
namett 
:tt 
$strtt 1
,tt1 2
tableuu 
:uu 
$struu 
,uu 
columnvv 
:vv 
$strvv *
)vv* +
;vv+ ,
migrationBuilderxx 
.xx 
CreateIndexxx (
(xx( )
nameyy 
:yy 
$stryy +
,yy+ ,
tablezz 
:zz 
$strzz 
,zz 
column{{ 
:{{ 
$str{{ $
){{$ %
;{{% &
migrationBuilder}} 
.}} 
CreateIndex}} (
(}}( )
name~~ 
:~~ 
$str~~ 0
,~~0 1
table 
: 
$str 
, 
column
ÄÄ 
:
ÄÄ 
$str
ÄÄ )
)
ÄÄ) *
;
ÄÄ* +
migrationBuilder
ÇÇ 
.
ÇÇ 
CreateIndex
ÇÇ (
(
ÇÇ( )
name
ÉÉ 
:
ÉÉ 
$str
ÉÉ '
,
ÉÉ' (
table
ÑÑ 
:
ÑÑ 
$str
ÑÑ 
,
ÑÑ 
column
ÖÖ 
:
ÖÖ 
$str
ÖÖ  
)
ÖÖ  !
;
ÖÖ! "
migrationBuilder
áá 
.
áá 
CreateIndex
áá (
(
áá( )
name
àà 
:
àà 
$str
àà &
,
àà& '
table
ââ 
:
ââ 
$str
ââ 
,
ââ 
column
ää 
:
ää 
$str
ää 
,
ää  
unique
ãã 
:
ãã 
true
ãã 
,
ãã 
filter
åå 
:
åå 
$str
åå )
)
åå) *
;
åå* +
}
çç 	
	protected
êê 
override
êê 
void
êê 
Down
êê  $
(
êê$ %
MigrationBuilder
êê% 5
migrationBuilder
êê6 F
)
êêF G
{
ëë 	#
ArgumentNullException
íí !
.
íí! "
ThrowIfNull
íí" -
(
íí- .
migrationBuilder
íí. >
)
íí> ?
;
íí? @
migrationBuilder
îî 
.
îî 
	DropTable
îî &
(
îî& '
name
ïï 
:
ïï 
$str
ïï 
)
ïï 
;
ïï 
migrationBuilder
óó 
.
óó 
	DropTable
óó &
(
óó& '
name
òò 
:
òò 
$str
òò "
)
òò" #
;
òò# $
migrationBuilder
öö 
.
öö 
	DropTable
öö &
(
öö& '
name
õõ 
:
õõ 
$str
õõ 
)
õõ 
;
õõ 
}
úú 	
}
ùù 
}ûû î
d/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Data/DatabaseInitializer.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Data !
;! "
public 
static 
class 
DatabaseInitializer '
{ 
public		 

static		 
async		 
Task		 #
InitializeDatabaseAsync		 4
(		4 5
this		5 9
WebApplication		: H
app		I L
,		L M
CancellationToken		N _
cancellationToken		` q
=		r s
default		t {
)		{ |
{

 !
ArgumentNullException 
. 
ThrowIfNull )
() *
app* -
)- .
;. /
await 
using 
var 
scope 
= 
app  #
.# $
Services$ ,
., -
CreateAsyncScope- =
(= >
)> ?
;? @
var 
logger 
= 
scope 
. 
ServiceProvider *
.* +
GetRequiredService+ =
<= >
ILoggerFactory> L
>L M
(M N
)N O
.O P
CreateLoggerP \
(\ ]
nameof] c
(c d
DatabaseInitializerd w
)w x
)x y
;y z
var 
db 
= 
scope 
. 
ServiceProvider &
.& '
GetRequiredService' 9
<9 :
AppDbContext: F
>F G
(G H
)H I
;I J
if 

( 
db 
. 
Database 
. 
IsRelational $
($ %
)% &
&&' )
app* -
.- .
Configuration. ;
.; <
GetValue< D
(D E
$strE h
,h i
truej n
)n o
)o p
{ 	
logger 
. 
ApplyingMigrations %
(% &
)& '
;' (
await 
db 
. 
Database 
. 
MigrateAsync *
(* +
cancellationToken+ <
)< =
;= >
logger 
. 
DatabaseUpToDate #
(# $
)$ %
;% &
} 	
var 
seeder 
= 
scope 
. 
ServiceProvider *
.* +
GetRequiredService+ =
<= >
AdminSeeder> I
>I J
(J K
)K L
;L M
await 
seeder 
. 
	SeedAsync 
( 
cancellationToken 0
)0 1
;1 2
} 
} ä
q/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Data/Configurations/UserConfiguration.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Data !
.! "
Configurations" 0
;0 1
public 
sealed 
class 
UserConfiguration %
:& '$
IEntityTypeConfiguration( @
<@ A
UserA E
>E F
{ 
public		 

void		 
	Configure		 
(		 
EntityTypeBuilder		 +
<		+ ,
User		, 0
>		0 1
builder		2 9
)		9 :
{

 !
ArgumentNullException 
. 
ThrowIfNull )
() *
builder* 1
)1 2
;2 3
builder 
. 
ToTable 
( 
$str 
)  
;  !
builder 
. 
Property 
( 
u 
=> 
u 
.  
FullName  (
)( )
.) *
HasMaxLength* 6
(6 7
$num7 :
): ;
.; <

IsRequired< F
(F G
)G H
;H I
builder 
. 
Property 
( 
u 
=> 
u 
.  
Email  %
)% &
.& '
HasMaxLength' 3
(3 4
$num4 7
)7 8
.8 9

IsRequired9 C
(C D
)D E
;E F
builder 
. 
Property 
( 
u 
=> 
u 
.  
PasswordHash  ,
), -
.- .
HasMaxLength. :
(: ;
$num; >
)> ?
.? @

IsRequired@ J
(J K
)K L
;L M
builder 
. 
Property 
( 
u 
=> 
u 
.  
Role  $
)$ %
.% &
HasConversion& 3
<3 4
string4 :
>: ;
(; <
)< =
.= >
HasMaxLength> J
(J K
$numK M
)M N
.N O

IsRequiredO Y
(Y Z
)Z [
;[ \
builder 
. 
Property 
( 
u 
=> 
u 
.  
TokenVersion  ,
), -
.- .
IsConcurrencyToken. @
(@ A
)A B
;B C
builder 
. 
HasIndex 
( 
u 
=> 
u 
.  
Email  %
)% &
.& '
IsUnique' /
(/ 0
)0 1
.1 2
	HasFilter2 ;
(; <
$str< M
)M N
;N O
} 
} Î*
u/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Data/Configurations/TaskItemConfiguration.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Data !
.! "
Configurations" 0
;0 1
public 
sealed 
class !
TaskItemConfiguration )
:* +$
IEntityTypeConfiguration, D
<D E
TaskItemE M
>M N
{ 
public		 

void		 
	Configure		 
(		 
EntityTypeBuilder		 +
<		+ ,
TaskItem		, 4
>		4 5
builder		6 =
)		= >
{

 !
ArgumentNullException 
. 
ThrowIfNull )
() *
builder* 1
)1 2
;2 3
builder 
. 
ToTable 
( 
$str 
)  
;  !
builder 
. 
Property 
( 
t 
=> 
t 
.  
Title  %
)% &
.& '
HasMaxLength' 3
(3 4
$num4 7
)7 8
.8 9

IsRequired9 C
(C D
)D E
;E F
builder 
. 
Property 
( 
t 
=> 
t 
.  
Description  +
)+ ,
., -
HasMaxLength- 9
(9 :
$num: >
)> ?
;? @
builder 
. 
Property 
( 
t 
=> 
t 
.  
Status  &
)& '
.' (
HasConversion( 5
<5 6
string6 <
>< =
(= >
)> ?
.? @
HasMaxLength@ L
(L M
$numM O
)O P
.P Q

IsRequiredQ [
([ \
)\ ]
;] ^
builder 
. 
Property 
( 
t 
=> 
t 
.  
Priority  (
)( )
.) *
HasConversion* 7
<7 8
string8 >
>> ?
(? @
)@ A
.A B
HasMaxLengthB N
(N O
$numO Q
)Q R
.R S

IsRequiredS ]
(] ^
)^ _
;_ `
builder 
. 
Property 
( 
t 
=> 
t 
.  
Revision  (
)( )
.) *
IsConcurrencyToken* <
(< =
)= >
;> ?
builder 
. 
HasOne 
( 
t 
=> 
t 
. 
Category &
)& '
. 
WithMany 
( 
c 
=> 
c 
. 
Tasks "
)" #
.   
HasForeignKey   
(   
t   
=>   
t    !
.  ! "

CategoryId  " ,
)  , -
.!! 
OnDelete!! 
(!! 
DeleteBehavior!! $
.!!$ %
ClientNoAction!!% 3
)!!3 4
;!!4 5
builder## 
.## 
HasOne## 
(## 
t## 
=>## 
t## 
.## 
AssignedToUser## ,
)##, -
.$$ 
WithMany$$ 
($$ 
u$$ 
=>$$ 
u$$ 
.$$ 
AssignedTasks$$ *
)$$* +
.%% 
HasForeignKey%% 
(%% 
t%% 
=>%% 
t%%  !
.%%! "
AssignedToUserId%%" 2
)%%2 3
.&& 
OnDelete&& 
(&& 
DeleteBehavior&& $
.&&$ %
ClientNoAction&&% 3
)&&3 4
;&&4 5
builder(( 
.(( 
HasOne(( 
((( 
t(( 
=>(( 
t(( 
.(( 
CreatedByUser(( +
)((+ ,
.)) 
WithMany)) 
()) 
u)) 
=>)) 
u)) 
.)) 
CreatedTasks)) )
)))) *
.** 
HasForeignKey** 
(** 
t** 
=>** 
t**  !
.**! "
CreatedByUserId**" 1
)**1 2
.++ 
OnDelete++ 
(++ 
DeleteBehavior++ $
.++$ %
ClientNoAction++% 3
)++3 4
;++4 5
builder-- 
.-- 
HasIndex-- 
(-- 
t-- 
=>-- 
t-- 
.--  
AssignedToUserId--  0
)--0 1
;--1 2
builder.. 
... 
HasIndex.. 
(.. 
t.. 
=>.. 
t.. 
...  
CreatedByUserId..  /
)../ 0
;..0 1
builder// 
.// 
HasIndex// 
(// 
t// 
=>// 
t// 
.//  
Status//  &
)//& '
;//' (
builder00 
.00 
HasIndex00 
(00 
t00 
=>00 
t00 
.00  
DueDate00  '
)00' (
;00( )
}11 
}22 ¡
u/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Data/Configurations/CategoryConfiguration.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Data !
.! "
Configurations" 0
;0 1
public 
sealed 
class !
CategoryConfiguration )
:* +$
IEntityTypeConfiguration, D
<D E
CategoryE M
>M N
{ 
private		 
static		 
readonly		 
DateTime		 $
SeedDate		% -
=		. /
new		0 3
(		3 4
$num		4 8
,		8 9
$num		: ;
,		; <
$num		= >
,		> ?
$num		@ A
,		A B
$num		C D
,		D E
$num		F G
,		G H
DateTimeKind		I U
.		U V
Utc		V Y
)		Y Z
;		Z [
public 

void 
	Configure 
( 
EntityTypeBuilder +
<+ ,
Category, 4
>4 5
builder6 =
)= >
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
builder* 1
)1 2
;2 3
builder 
. 
ToTable 
( 
$str $
)$ %
;% &
builder 
. 
Property 
( 
c 
=> 
c 
.  
Name  $
)$ %
.% &
HasMaxLength& 2
(2 3
$num3 6
)6 7
.7 8

IsRequired8 B
(B C
)C D
;D E
builder 
. 
Property 
( 
c 
=> 
c 
.  
Description  +
)+ ,
., -
HasMaxLength- 9
(9 :
$num: =
)= >
;> ?
builder 
. 
HasIndex 
( 
c 
=> 
c 
.  
Name  $
)$ %
.% &
IsUnique& .
(. /
)/ 0
.0 1
	HasFilter1 :
(: ;
$str; L
)L M
;M N
builder 
. 
HasData 
( 
new 
Category 
{ 
Id 
= 
$num  !
,! "
Name# '
=( )
$str* 0
,0 1
Description2 =
=> ?
$str@ T
,T U
	CreatedAtV _
=` a
SeedDateb j
}k l
,l m
new 
Category 
{ 
Id 
= 
$num  !
,! "
Name# '
=( )
$str* 4
,4 5
Description6 A
=B C
$strD T
,T U
	CreatedAtV _
=` a
SeedDateb j
}k l
,l m
new 
Category 
{ 
Id 
= 
$num  !
,! "
Name# '
=( )
$str* 1
,1 2
Description3 >
=? @
$strA [
,[ \
	CreatedAt] f
=g h
SeedDatei q
}r s
)s t
;t u
} 
} ∂
x/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Data/Configurations/ActivityLogConfiguration.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Data !
.! "
Configurations" 0
;0 1
public 
sealed 
class $
ActivityLogConfiguration ,
:- .$
IEntityTypeConfiguration/ G
<G H
ActivityLogH S
>S T
{ 
public		 

void		 
	Configure		 
(		 
EntityTypeBuilder		 +
<		+ ,
ActivityLog		, 7
>		7 8
builder		9 @
)		@ A
{

 !
ArgumentNullException 
. 
ThrowIfNull )
() *
builder* 1
)1 2
;2 3
builder 
. 
ToTable 
( 
$str &
)& '
;' (
builder 
. 
Property 
( 
a 
=> 
a 
.  
Action  &
)& '
.' (
HasConversion( 5
<5 6
string6 <
>< =
(= >
)> ?
.? @
HasMaxLength@ L
(L M
$numM O
)O P
.P Q

IsRequiredQ [
([ \
)\ ]
;] ^
builder 
. 
Property 
( 
a 
=> 
a 
.  
Details  '
)' (
.( )
HasMaxLength) 5
(5 6
$num6 :
): ;
.; <

IsRequired< F
(F G
)G H
;H I
builder 
. 
HasOne 
( 
a 
=> 
a 
. 
TaskItem &
)& '
. 
WithMany 
( 
t 
=> 
t 
. 

Activities '
)' (
. 
HasForeignKey 
( 
a 
=> 
a  !
.! "

TaskItemId" ,
), -
. 
OnDelete 
( 
DeleteBehavior $
.$ %
ClientNoAction% 3
)3 4
;4 5
builder 
. 
HasOne 
( 
a 
=> 
a 
. 
User "
)" #
. 
WithMany 
( 
) 
. 
HasForeignKey 
( 
a 
=> 
a  !
.! "
UserId" (
)( )
. 
OnDelete 
( 
DeleteBehavior $
.$ %
ClientNoAction% 3
)3 4
;4 5
builder 
. 
HasQueryFilter 
( 
a  
=>! #
a$ %
.% &
TaskItem& .
!=/ 1
null2 6
&&7 9
!: ;
a; <
.< =
TaskItem= E
.E F
	IsDeletedF O
)O P
;P Q
builder"" 
."" 
HasIndex"" 
("" 
a"" 
=>"" 
new"" !
{""" #
a""$ %
.""% &

TaskItemId""& 0
,""0 1
a""2 3
.""3 4
	CreatedAt""4 =
}""> ?
)""? @
;""@ A
}## 
}$$ :
]/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Data/AppDbContext.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Data !
;! "
public 
class 
AppDbContext 
: 
	DbContext %
{ 
public 

AppDbContext 
( 
DbContextOptions (
<( )
AppDbContext) 5
>5 6
options7 >
)> ?
: 	
base
 
( 
options 
) 
{ 
} 
public 

DbSet 
< 
User 
> 
Users 
=> 
Set  #
<# $
User$ (
>( )
() *
)* +
;+ ,
public 

DbSet 
< 
TaskItem 
> 
Tasks  
=>! #
Set$ '
<' (
TaskItem( 0
>0 1
(1 2
)2 3
;3 4
public 

DbSet 
< 
Category 
> 

Categories %
=>& (
Set) ,
<, -
Category- 5
>5 6
(6 7
)7 8
;8 9
public 

DbSet 
< 
ActivityLog 
> 
ActivityLogs *
=>+ -
Set. 1
<1 2
ActivityLog2 =
>= >
(> ?
)? @
;@ A
	protected 
override 
void 
OnModelCreating +
(+ ,
ModelBuilder, 8
modelBuilder9 E
)E F
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
modelBuilder* 6
)6 7
;7 8
base 
. 
OnModelCreating 
( 
modelBuilder )
)) *
;* +
modelBuilder 
. +
ApplyConfigurationsFromAssembly 4
(4 5
typeof5 ;
(; <
AppDbContext< H
)H I
.I J
AssemblyJ R
)R S
;S T
foreach## 
(## 
var## 

entityType## 
in##  "
modelBuilder### /
.##/ 0
Model##0 5
.##5 6
GetEntityTypes##6 D
(##D E
)##E F
.$$ 
Where$$ 
($$ 
t$$ 
=>$$  
typeof$$! '
($$' (

BaseEntity$$( 2
)$$2 3
.$$3 4
IsAssignableFrom$$4 D
($$D E
t$$E F
.$$F G
ClrType$$G N
)$$N O
)$$O P
)$$P Q
{%% 	
var&& 
	parameter&& 
=&& 

Expression&& &
.&&& '
	Parameter&&' 0
(&&0 1

entityType&&1 ;
.&&; <
ClrType&&< C
,&&C D
$str&&E H
)&&H I
;&&I J
var'' 
	isDeleted'' 
='' 

Expression'' &
.''& '
Property''' /
(''/ 0
	parameter''0 9
,''9 :
nameof''; A
(''A B

BaseEntity''B L
.''L M
	IsDeleted''M V
)''V W
)''W X
;''X Y
var(( 
filter(( 
=(( 

Expression(( #
.((# $
Lambda(($ *
(((* +

Expression((+ 5
.((5 6
Not((6 9
(((9 :
	isDeleted((: C
)((C D
,((D E
	parameter((F O
)((O P
;((P Q
modelBuilder)) 
.)) 
Entity)) 
())  

entityType))  *
.))* +
ClrType))+ 2
)))2 3
.))3 4
HasQueryFilter))4 B
())B C
filter))C I
)))I J
;))J K
}** 	
}++ 
public-- 

override-- 
Task-- 
<-- 
int-- 
>-- 
SaveChangesAsync-- .
(--. /
bool--/ 3%
acceptAllChangesOnSuccess--4 M
,--M N
CancellationToken--O `
cancellationToken--a r
=--s t
default--u |
)--| }
{.. #
ApplyAuditAndSoftDelete// 
(//  
)//  !
;//! "
return00 
base00 
.00 
SaveChangesAsync00 $
(00$ %%
acceptAllChangesOnSuccess00% >
,00> ?
cancellationToken00@ Q
)00Q R
;00R S
}11 
public33 

override33 
int33 
SaveChanges33 #
(33# $
bool33$ (%
acceptAllChangesOnSuccess33) B
)33B C
{44 #
ApplyAuditAndSoftDelete55 
(55  
)55  !
;55! "
return66 
base66 
.66 
SaveChanges66 
(66  %
acceptAllChangesOnSuccess66  9
)669 :
;66: ;
}77 
private== 
void== #
ApplyAuditAndSoftDelete== (
(==( )
)==) *
{>> 
var?? 
now?? 
=?? 
DateTime?? 
.?? 
UtcNow?? !
;??! "
foreachAA 
(AA 
varAA 
entryAA 
inAA 
ChangeTrackerAA +
.AA+ ,
EntriesAA, 3
<AA3 4

BaseEntityAA4 >
>AA> ?
(AA? @
)AA@ A
)AAA B
{BB 	
ifDD 
(DD 
entryDD 
.DD 
EntityDD 
isDD 
TaskItemDD  (
taskDD) -
&&DD. 0
entryDD1 6
.DD6 7
StateDD7 <
isDD= ?
EntityStateDD@ K
.DDK L
ModifiedDDL T
orDDU W
EntityStateDDX c
.DDc d
DeletedDDd k
)DDk l
{EE 
taskFF 
.FF 
RevisionFF 
++FF 
;FF  
}GG 
switchII 
(II 
entryII 
.II 
StateII 
)II  
{JJ 
caseKK 
EntityStateKK  
.KK  !
AddedKK! &
:KK& '
entryLL 
.LL 
EntityLL  
.LL  !
	CreatedAtLL! *
=LL+ ,
nowLL- 0
;LL0 1
breakMM 
;MM 
caseOO 
EntityStateOO  
.OO  !
ModifiedOO! )
:OO) *
entryPP 
.PP 
EntityPP  
.PP  !
	UpdatedAtPP! *
=PP+ ,
nowPP- 0
;PP0 1
breakQQ 
;QQ 
caseSS 
EntityStateSS  
.SS  !
DeletedSS! (
:SS( )
entryTT 
.TT 
StateTT 
=TT  !
EntityStateTT" -
.TT- .
ModifiedTT. 6
;TT6 7
entryUU 
.UU 
EntityUU  
.UU  !
	IsDeletedUU! *
=UU+ ,
trueUU- 1
;UU1 2
entryVV 
.VV 
EntityVV  
.VV  !
	DeletedAtVV! *
=VV+ ,
nowVV- 0
;VV0 1
entryWW 
.WW 
EntityWW  
.WW  !
	UpdatedAtWW! *
=WW+ ,
nowWW- 0
;WW0 1
breakXX 
;XX 
}YY 
}ZZ 	
}[[ 
}\\ ï=
\/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Data/AdminSeeder.cs
	namespace		 	
TaskManagement		
 
.		 
Api		 
.		 
Data		 !
;		! "
public 
sealed 
class 
AdminSeeder 
{ 
private 
readonly 
AppDbContext !
_db" %
;% &
private 
readonly 
IPasswordHasher $
_passwordHasher% 4
;4 5
private 
readonly 
AdminSeedOptions %
_options& .
;. /
private 
readonly 
ILogger 
< 
AdminSeeder (
>( )
_logger* 1
;1 2
public 

AdminSeeder 
( 
AppDbContext 
db 
, 
IPasswordHasher 
passwordHasher &
,& '
IOptions 
< 
AdminSeedOptions !
>! "
options# *
,* +
ILogger 
< 
AdminSeeder 
> 
logger #
)# $
{ !
ArgumentNullException 
. 
ThrowIfNull )
() *
options* 1
)1 2
;2 3
_db 
= 
db 
?? 
throw 
new !
ArgumentNullException 3
(3 4
nameof4 :
(: ;
db; =
)= >
)> ?
;? @
_passwordHasher 
= 
passwordHasher (
??) +
throw, 1
new2 5!
ArgumentNullException6 K
(K L
nameofL R
(R S
passwordHasherS a
)a b
)b c
;c d
_options 
= 
options 
. 
Value  
??! #
throw$ )
new* -!
ArgumentNullException. C
(C D
nameofD J
(J K
optionsK R
)R S
)S T
;T U
_logger   
=   
logger   
??   
throw   !
new  " %!
ArgumentNullException  & ;
(  ; <
nameof  < B
(  B C
logger  C I
)  I J
)  J K
;  K L
}!! 
public## 

async## 
Task## 
	SeedAsync## 
(##  
CancellationToken##  1
cancellationToken##2 C
=##D E
default##F M
)##M N
{$$ 
var%% 
admin%% 
=%% 
await%% 
_db%% 
.%% 
Users%% #
.%%# $
FirstOrDefaultAsync%%$ 7
(%%7 8
u%%8 9
=>%%: <
u%%= >
.%%> ?
Role%%? C
==%%D F
UserRole%%G O
.%%O P
Admin%%P U
,%%U V
cancellationToken%%W h
)%%h i
;%%i j
if&& 

(&& 
admin&& 
is&& 
not&& 
null&& 
&&&&  
!&&! "
_options&&" *
.&&* +
ResetPassword&&+ 8
)&&8 9
{'' 	
return(( 
;(( 
})) 	
if++ 

(++ 
string++ 
.++ 
IsNullOrWhiteSpace++ %
(++% &
_options++& .
.++. /
Email++/ 4
)++4 5
||++6 8
string++9 ?
.++? @
IsNullOrWhiteSpace++@ R
(++R S
_options++S [
.++[ \
Password++\ d
)++d e
)++e f
{,, 	
_logger-- 
.-- "
AdminSeedNotConfigured-- *
(--* +
)--+ ,
;--, -
return.. 
;.. 
}// 	
if11 

(11 
_options11 
.11 
Password11 
.11 
Length11 $
>11% &
LoginRequest11' 3
.113 4
MaxPasswordLength114 E
)11E F
{22 	
_logger44 
.44 $
AdminSeedPasswordTooLong44 ,
(44, -
LoginRequest44- 9
.449 :
MaxPasswordLength44: K
)44K L
;44L M
return55 
;55 
}66 	
var88 
email88 
=88 
AuthService88 
.88  
NormalizeEmail88  .
(88. /
_options88/ 7
.887 8
Email888 =
)88= >
;88> ?
if:: 

(:: 
admin:: 
is:: 
not:: 
null:: 
):: 
{;; 	
await<< #
ResetAdminPasswordAsync<< )
(<<) *
admin<<* /
,<</ 0
email<<1 6
,<<6 7
cancellationToken<<8 I
)<<I J
;<<J K
return== 
;== 
}>> 	
if@@ 

(@@ 
await@@ 
_db@@ 
.@@ 
Users@@ 
.@@ 
AnyAsync@@ $
(@@$ %
u@@% &
=>@@' )
u@@* +
.@@+ ,
Email@@, 1
==@@2 4
email@@5 :
,@@: ;
cancellationToken@@< M
)@@M N
)@@N O
{AA 	
_loggerBB 
.BB 
AdminSeedEmailTakenBB '
(BB' (
)BB( )
;BB) *
returnCC 
;CC 
}DD 	
_dbFF 
.FF 
UsersFF 
.FF 
AddFF 
(FF 
newFF 
UserFF 
{GG 	
FullNameHH 
=HH 
_optionsHH 
.HH  
FullNameHH  (
,HH( )
EmailII 
=II 
emailII 
,II 
PasswordHashJJ 
=JJ 
_passwordHasherJJ *
.JJ* +
HashJJ+ /
(JJ/ 0
_optionsJJ0 8
.JJ8 9
PasswordJJ9 A
)JJA B
,JJB C
RoleKK 
=KK 
UserRoleKK 
.KK 
AdminKK !
,KK! "
}LL 	
)LL	 

;LL
 
awaitNN 
_dbNN 
.NN 
SaveChangesAsyncNN "
(NN" #
cancellationTokenNN# 4
)NN4 5
;NN5 6
_loggerOO 
.OO 
AdminSeededOO 
(OO 
)OO 
;OO 
}PP 
privateSS 
asyncSS 
TaskSS #
ResetAdminPasswordAsyncSS .
(SS. /
UserSS/ 3
adminSS4 9
,SS9 :
stringSS; A
emailSSB G
,SSG H
CancellationTokenSSI Z
cancellationTokenSS[ l
)SSl m
{TT 
ifUU 

(UU 
adminUU 
.UU 
EmailUU 
!=UU 
emailUU  
)UU  !
{VV 	
_loggerXX 
.XX +
AdminPasswordResetEmailMismatchXX 3
(XX3 4
)XX4 5
;XX5 6
returnYY 
;YY 
}ZZ 	
admin\\ 
.\\ 
PasswordHash\\ 
=\\ 
_passwordHasher\\ ,
.\\, -
Hash\\- 1
(\\1 2
_options\\2 :
.\\: ;
Password\\; C
!\\C D
)\\D E
;\\E F
admin]] 
.]] 
TokenVersion]] 
++]] 
;]] 
await^^ 
_db^^ 
.^^ 
SaveChangesAsync^^ "
(^^" #
cancellationToken^^# 4
)^^4 5
;^^5 6
_logger__ 
.__ 
AdminPasswordReset__ "
(__" #
admin__# (
.__( )
Id__) +
)__+ ,
;__, -
}`` 
}aa €A
g/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Controllers/UsersController.cs
	namespace		 	
TaskManagement		
 
.		 
Api		 
.		 
Controllers		 (
;		( )
[ 
ApiController 
] 
[ 
Route 
( 
$str 
) 
] 
[ 
	Authorize 

]
 
[ 
Produces 	
(	 

$str
 
) 
] 
[  
ProducesResponseType 
( 
StatusCodes !
.! "!
Status401Unauthorized" 7
)7 8
]8 9
public 
sealed 
class 
UsersController #
:$ %
ControllerBase& 4
{ 
private 
readonly 
IUserService !
_userService" .
;. /
public 

UsersController 
( 
IUserService '
userService( 3
)3 4
{ 
_userService 
= 
userService "
??# %
throw& +
new, /!
ArgumentNullException0 E
(E F
nameofF L
(L M
userServiceM X
)X Y
)Y Z
;Z [
} 
[ 
HttpGet 
( 
$str 
) 
] 
[  
ProducesResponseType 
< 
UserDto !
>! "
(" #
StatusCodes# .
.. /
Status200OK/ :
): ;
]; <
public 

async 
Task 
< 
ActionResult "
<" #
UserDto# *
>* +
>+ ,
GetMe- 2
(2 3
CancellationToken3 D
cancellationTokenE V
)V W
=>X Z
Ok 

(
 
await 
_userService 
. 
GetByIdAsync *
(* +
User+ /
./ 0
	GetUserId0 9
(9 :
): ;
,; <
cancellationToken= N
)N O
)O P
;P Q
[   
HttpPut   
(   
$str   
)   
]   
[!!  
ProducesResponseType!! 
<!! 
UserDto!! !
>!!! "
(!!" #
StatusCodes!!# .
.!!. /
Status200OK!!/ :
)!!: ;
]!!; <
[""  
ProducesResponseType"" 
<"" $
ValidationProblemDetails"" 2
>""2 3
(""3 4
StatusCodes""4 ?
.""? @
Status400BadRequest""@ S
)""S T
]""T U
public## 

async## 
Task## 
<## 
ActionResult## "
<##" #
UserDto### *
>##* +
>##+ ,
UpdateMe##- 5
(##5 6 
UpdateProfileRequest##6 J
request##K R
,##R S
CancellationToken##T e
cancellationToken##f w
)##w x
=>##y {
Ok$$ 

($$
 
await$$ 
_userService$$ 
.$$ 
UpdateProfileAsync$$ 0
($$0 1
User$$1 5
.$$5 6
	GetUserId$$6 ?
($$? @
)$$@ A
,$$A B
request$$C J
,$$J K
cancellationToken$$L ]
)$$] ^
)$$^ _
;$$_ `
['' 
HttpPost'' 
('' 
$str'' 
)'' 
]'' 
[(( 
EnableRateLimiting(( 
((( "
RateLimitingExtensions(( .
.((. /

AuthPolicy((/ 9
)((9 :
]((: ;
[))  
ProducesResponseType)) 
<)) 
AuthResponse)) &
>))& '
())' (
StatusCodes))( 3
.))3 4
Status200OK))4 ?
)))? @
]))@ A
[**  
ProducesResponseType** 
<** 
ProblemDetails** (
>**( )
(**) *
StatusCodes*** 5
.**5 6
Status400BadRequest**6 I
)**I J
]**J K
[++  
ProducesResponseType++ 
<++ 
ProblemDetails++ (
>++( )
(++) *
StatusCodes++* 5
.++5 6$
Status429TooManyRequests++6 N
)++N O
]++O P
public,, 

async,, 
Task,, 
<,, 
ActionResult,, "
<,," #
AuthResponse,,# /
>,,/ 0
>,,0 1
ChangePassword,,2 @
(,,@ A!
ChangePasswordRequest,,A V
request,,W ^
,,,^ _
CancellationToken,,` q
cancellationToken	,,r É
)
,,É Ñ
=>
,,Ö á
Ok-- 

(--
 
await-- 
_userService-- 
.-- 
ChangePasswordAsync-- 1
(--1 2
User--2 6
.--6 7
	GetUserId--7 @
(--@ A
)--A B
,--B C
request--D K
,--K L
cancellationToken--M ^
)--^ _
)--_ `
;--` a
[00 
HttpGet00 
]00 
[11 
	Authorize11 
(11 
Roles11 
=11 $
AuthenticationExtensions11 /
.11/ 0
	AdminRole110 9
)119 :
]11: ;
[22  
ProducesResponseType22 
<22 
IReadOnlyList22 '
<22' (
UserDto22( /
>22/ 0
>220 1
(221 2
StatusCodes222 =
.22= >
Status200OK22> I
)22I J
]22J K
[33  
ProducesResponseType33 
(33 
StatusCodes33 %
.33% &
Status403Forbidden33& 8
)338 9
]339 :
public44 

async44 
Task44 
<44 
ActionResult44 "
<44" #
IReadOnlyList44# 0
<440 1
UserDto441 8
>448 9
>449 :
>44: ;
GetUsers44< D
(44D E
[44E F
	FromQuery44F O
]44O P
string44Q W
?44W X
search44Y _
,44_ `
CancellationToken44a r
cancellationToken	44s Ñ
)
44Ñ Ö
=>
44Ü à
Ok55 

(55
 
await55 
_userService55 
.55 
GetUsersAsync55 +
(55+ ,
search55, 2
,552 3
cancellationToken554 E
)55E F
)55F G
;55G H
[88 

HttpDelete88 
(88 
$str88 
)88 
]88 
[99 
	Authorize99 
(99 
Roles99 
=99 $
AuthenticationExtensions99 /
.99/ 0
	AdminRole990 9
)999 :
]99: ;
[::  
ProducesResponseType:: 
(:: 
StatusCodes:: %
.::% &
Status204NoContent::& 8
)::8 9
]::9 :
[;;  
ProducesResponseType;; 
<;; 
ProblemDetails;; (
>;;( )
(;;) *
StatusCodes;;* 5
.;;5 6
Status400BadRequest;;6 I
);;I J
];;J K
[<<  
ProducesResponseType<< 
(<< 
StatusCodes<< %
.<<% &
Status403Forbidden<<& 8
)<<8 9
]<<9 :
[==  
ProducesResponseType== 
<== 
ProblemDetails== (
>==( )
(==) *
StatusCodes==* 5
.==5 6
Status404NotFound==6 G
)==G H
]==H I
public>> 

async>> 
Task>> 
<>> 
IActionResult>> #
>>># $

DeleteUser>>% /
(>>/ 0
int>>0 3
id>>4 6
,>>6 7
CancellationToken>>8 I
cancellationToken>>J [
)>>[ \
{?? 
await@@ 
_userService@@ 
.@@ 
DeleteUserAsync@@ *
(@@* +
id@@+ -
,@@- .
User@@/ 3
.@@3 4
	GetUserId@@4 =
(@@= >
)@@> ?
,@@? @
cancellationToken@@A R
)@@R S
;@@S T
returnAA 
	NoContentAA 
(AA 
)AA 
;AA 
}BB 
}CC ¯m
g/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Controllers/TasksController.cs
	namespace

 	
TaskManagement


 
.

 
Api

 
.

 
Controllers

 (
;

( )
[ 
ApiController 
] 
[ 
Route 
( 
$str 
) 
] 
[ 
	Authorize 

]
 
[ 
Produces 	
(	 

$str
 
) 
] 
[  
ProducesResponseType 
( 
StatusCodes !
.! "!
Status401Unauthorized" 7
)7 8
]8 9
public 
sealed 
class 
TasksController #
:$ %
ControllerBase& 4
{ 
private 
readonly 
ITaskService !
_taskService" .
;. /
public 

TasksController 
( 
ITaskService '
taskService( 3
)3 4
{ 
_taskService 
= 
taskService "
??# %
throw& +
new, /!
ArgumentNullException0 E
(E F
nameofF L
(L M
taskServiceM X
)X Y
)Y Z
;Z [
} 
[ 
HttpGet 
] 
[  
ProducesResponseType 
< 
PagedResult %
<% &
TaskDto& -
>- .
>. /
(/ 0
StatusCodes0 ;
.; <
Status200OK< G
)G H
]H I
[  
ProducesResponseType 
< $
ValidationProblemDetails 2
>2 3
(3 4
StatusCodes4 ?
.? @
Status400BadRequest@ S
)S T
]T U
public 

async 
Task 
< 
ActionResult "
<" #
PagedResult# .
<. /
TaskDto/ 6
>6 7
>7 8
>8 9
GetTasks: B
(B C
[C D
	FromQueryD M
]M N
	TaskQueryO X
queryY ^
,^ _
CancellationToken` q
cancellationToken	r É
)
É Ñ
=>
Ö á
Ok   

(  
 
await   
_taskService   
.   
GetTasksAsync   +
(  + ,
query  , 1
,  1 2
cancellationToken  3 D
)  D E
)  E F
;  F G
public## 

const## 
string## !
ExportTruncatedHeader## -
=##. /
$str##0 D
;##D E
[)) 
HttpGet)) 
()) 
$str)) 
))) 
])) 
[** 
Produces** 
(** 
$str** 
)** 
]** 
[++  
ProducesResponseType++ 
<++ 
FileContentResult++ +
>+++ ,
(++, -
StatusCodes++- 8
.++8 9
Status200OK++9 D
,++D E
$str++F P
)++P Q
]++Q R
[,,  
ProducesResponseType,, 
<,, $
ValidationProblemDetails,, 2
>,,2 3
(,,3 4
StatusCodes,,4 ?
.,,? @
Status400BadRequest,,@ S
,,,S T
$str,,U o
),,o p
],,p q
public-- 

async-- 
Task-- 
<-- 
IActionResult-- #
>--# $
ExportTasks--% 0
(--0 1
[--1 2
	FromQuery--2 ;
]--; <
	TaskQuery--= F
query--G L
,--L M
CancellationToken--N _
cancellationToken--` q
)--q r
{.. 
var// 
export// 
=// 
await// 
_taskService// '
.//' (
ExportTasksAsync//( 8
(//8 9
query//9 >
,//> ?
cancellationToken//@ Q
)//Q R
;//R S
Response00 
.00 
Headers00 
[00 !
ExportTruncatedHeader00 .
]00. /
=000 1
export002 8
.008 9
	Truncated009 B
?00C D
$str00E K
:00L M
$str00N U
;00U V
var33 
bytes33 
=33 
Encoding33 
.33 
UTF833 !
.33! "
GetPreamble33" -
(33- .
)33. /
.33/ 0
Concat330 6
(336 7
Encoding337 ?
.33? @
UTF833@ D
.33D E
GetBytes33E M
(33M N
TaskCsv33N U
.33U V
Write33V [
(33[ \
export33\ b
.33b c
Tasks33c h
)33h i
)33i j
)33j k
.33k l
ToArray33l s
(33s t
)33t u
;33u v
var44 
fileName44 
=44 
$"44 
$str44 
{44  
DateTime44  (
.44( )
UtcNow44) /
.44/ 0
ToString440 8
(448 9
$str449 E
,44E F
CultureInfo44G R
.44R S
InvariantCulture44S c
)44c d
}44d e
$str44e i
"44i j
;44j k
return55 
File55 
(55 
bytes55 
,55 
$str55 4
,554 5
fileName556 >
)55> ?
;55? @
}66 
[99 
HttpGet99 
(99 
$str99 
)99 
]99 
[::  
ProducesResponseType:: 
<:: 
TaskDto:: !
>::! "
(::" #
StatusCodes::# .
.::. /
Status200OK::/ :
)::: ;
]::; <
[;;  
ProducesResponseType;; 
<;; 
ProblemDetails;; (
>;;( )
(;;) *
StatusCodes;;* 5
.;;5 6
Status404NotFound;;6 G
);;G H
];;H I
public<< 

async<< 
Task<< 
<<< 
ActionResult<< "
<<<" #
TaskDto<<# *
><<* +
><<+ ,
GetTask<<- 4
(<<4 5
int<<5 8
id<<9 ;
,<<; <
CancellationToken<<= N
cancellationToken<<O `
)<<` a
=><<b d
Ok== 

(==
 
await== 
_taskService== 
.== 
GetTaskAsync== *
(==* +
id==+ -
,==- .
cancellationToken==/ @
)==@ A
)==A B
;==B C
[@@ 
HttpPost@@ 
]@@ 
[AA  
ProducesResponseTypeAA 
<AA 
TaskDtoAA !
>AA! "
(AA" #
StatusCodesAA# .
.AA. /
Status201CreatedAA/ ?
)AA? @
]AA@ A
[BB  
ProducesResponseTypeBB 
<BB $
ValidationProblemDetailsBB 2
>BB2 3
(BB3 4
StatusCodesBB4 ?
.BB? @
Status400BadRequestBB@ S
)BBS T
]BBT U
[CC  
ProducesResponseTypeCC 
<CC 
ProblemDetailsCC (
>CC( )
(CC) *
StatusCodesCC* 5
.CC5 6
Status403ForbiddenCC6 H
)CCH I
]CCI J
publicDD 

asyncDD 
TaskDD 
<DD 
ActionResultDD "
<DD" #
TaskDtoDD# *
>DD* +
>DD+ ,

CreateTaskDD- 7
(DD7 8
CreateTaskRequestDD8 I
requestDDJ Q
,DDQ R
CancellationTokenDDS d
cancellationTokenDDe v
)DDv w
{EE 
varFF 
taskFF 
=FF 
awaitFF 
_taskServiceFF %
.FF% &
CreateTaskAsyncFF& 5
(FF5 6
requestFF6 =
,FF= >
cancellationTokenFF? P
)FFP Q
;FFQ R
returnGG 
CreatedAtActionGG 
(GG 
nameofGG %
(GG% &
GetTaskGG& -
)GG- .
,GG. /
newGG0 3
{GG4 5
idGG6 8
=GG9 :
taskGG; ?
.GG? @
IdGG@ B
}GGC D
,GGD E
taskGGF J
)GGJ K
;GGK L
}HH 
[KK 
HttpPutKK 
(KK 
$strKK 
)KK 
]KK 
[LL  
ProducesResponseTypeLL 
<LL 
TaskDtoLL !
>LL! "
(LL" #
StatusCodesLL# .
.LL. /
Status200OKLL/ :
)LL: ;
]LL; <
[MM  
ProducesResponseTypeMM 
<MM $
ValidationProblemDetailsMM 2
>MM2 3
(MM3 4
StatusCodesMM4 ?
.MM? @
Status400BadRequestMM@ S
)MMS T
]MMT U
[NN  
ProducesResponseTypeNN 
<NN 
ProblemDetailsNN (
>NN( )
(NN) *
StatusCodesNN* 5
.NN5 6
Status403ForbiddenNN6 H
)NNH I
]NNI J
[OO  
ProducesResponseTypeOO 
<OO 
ProblemDetailsOO (
>OO( )
(OO) *
StatusCodesOO* 5
.OO5 6
Status404NotFoundOO6 G
)OOG H
]OOH I
publicPP 

asyncPP 
TaskPP 
<PP 
ActionResultPP "
<PP" #
TaskDtoPP# *
>PP* +
>PP+ ,

UpdateTaskPP- 7
(PP7 8
intPP8 ;
idPP< >
,PP> ?
UpdateTaskRequestPP@ Q
requestPPR Y
,PPY Z
CancellationTokenPP[ l
cancellationTokenPPm ~
)PP~ 
=>
PPÄ Ç
OkQQ 

(QQ
 
awaitQQ 
_taskServiceQQ 
.QQ 
UpdateTaskAsyncQQ -
(QQ- .
idQQ. 0
,QQ0 1
requestQQ2 9
,QQ9 :
cancellationTokenQQ; L
)QQL M
)QQM N
;QQN O
[TT 
	HttpPatchTT 
(TT 
$strTT  
)TT  !
]TT! "
[UU  
ProducesResponseTypeUU 
<UU 
TaskDtoUU !
>UU! "
(UU" #
StatusCodesUU# .
.UU. /
Status200OKUU/ :
)UU: ;
]UU; <
[VV  
ProducesResponseTypeVV 
<VV 
ProblemDetailsVV (
>VV( )
(VV) *
StatusCodesVV* 5
.VV5 6
Status403ForbiddenVV6 H
)VVH I
]VVI J
[WW  
ProducesResponseTypeWW 
<WW 
ProblemDetailsWW (
>WW( )
(WW) *
StatusCodesWW* 5
.WW5 6
Status404NotFoundWW6 G
)WWG H
]WWH I
publicXX 

asyncXX 
TaskXX 
<XX 
ActionResultXX "
<XX" #
TaskDtoXX# *
>XX* +
>XX+ ,
UpdateStatusXX- 9
(XX9 :
intXX: =
idXX> @
,XX@ A#
UpdateTaskStatusRequestXXB Y
requestXXZ a
,XXa b
CancellationTokenXXc t
cancellationToken	XXu Ü
)
XXÜ á
=>
XXà ä
OkYY 

(YY
 
awaitYY 
_taskServiceYY 
.YY 
UpdateStatusAsyncYY /
(YY/ 0
idYY0 2
,YY2 3
requestYY4 ;
,YY; <
cancellationTokenYY= N
)YYN O
)YYO P
;YYP Q
[\\ 

HttpDelete\\ 
(\\ 
$str\\ 
)\\ 
]\\ 
[]]  
ProducesResponseType]] 
(]] 
StatusCodes]] %
.]]% &
Status204NoContent]]& 8
)]]8 9
]]]9 :
[^^  
ProducesResponseType^^ 
<^^ 
ProblemDetails^^ (
>^^( )
(^^) *
StatusCodes^^* 5
.^^5 6
Status403Forbidden^^6 H
)^^H I
]^^I J
[__  
ProducesResponseType__ 
<__ 
ProblemDetails__ (
>__( )
(__) *
StatusCodes__* 5
.__5 6
Status404NotFound__6 G
)__G H
]__H I
public`` 

async`` 
Task`` 
<`` 
IActionResult`` #
>``# $

DeleteTask``% /
(``/ 0
int``0 3
id``4 6
,``6 7
CancellationToken``8 I
cancellationToken``J [
)``[ \
{aa 
awaitbb 
_taskServicebb 
.bb 
DeleteTaskAsyncbb *
(bb* +
idbb+ -
,bb- .
cancellationTokenbb/ @
)bb@ A
;bbA B
returncc 
	NoContentcc 
(cc 
)cc 
;cc 
}dd 
[gg 
HttpGetgg 
(gg 
$strgg  
)gg  !
]gg! "
[hh  
ProducesResponseTypehh 
<hh 
IReadOnlyListhh '
<hh' (
ActivityDtohh( 3
>hh3 4
>hh4 5
(hh5 6
StatusCodeshh6 A
.hhA B
Status200OKhhB M
)hhM N
]hhN O
[ii  
ProducesResponseTypeii 
<ii 
ProblemDetailsii (
>ii( )
(ii) *
StatusCodesii* 5
.ii5 6
Status404NotFoundii6 G
)iiG H
]iiH I
publicjj 

asyncjj 
Taskjj 
<jj 
ActionResultjj "
<jj" #
IReadOnlyListjj# 0
<jj0 1
ActivityDtojj1 <
>jj< =
>jj= >
>jj> ?
GetActivityjj@ K
(jjK L
intjjL O
idjjP R
,jjR S
CancellationTokenjjT e
cancellationTokenjjf w
)jjw x
=>jjy {
Okkk 

(kk
 
awaitkk 
_taskServicekk 
.kk 
GetActivityAsynckk .
(kk. /
idkk/ 1
,kk1 2
cancellationTokenkk3 D
)kkD E
)kkE F
;kkF G
}ll ∆$
k/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Controllers/DashboardController.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Controllers (
;( )
[		 
ApiController		 
]		 
[

 
Route

 
(

 
$str

 
)

 
]

 
[ 
	Authorize 

]
 
[ 
Produces 	
(	 

$str
 
) 
] 
public 
sealed 
class 
DashboardController '
:( )
ControllerBase* 8
{ 
private 
readonly 
IDashboardService &
_dashboardService' 8
;8 9
public 

DashboardController 
( 
IDashboardService 0
dashboardService1 A
)A B
{ 
_dashboardService 
= 
dashboardService ,
??- /
throw0 5
new6 9!
ArgumentNullException: O
(O P
nameofP V
(V W
dashboardServiceW g
)g h
)h i
;i j
} 
[ 
HttpGet 
( 
$str 
) 
] 
[  
ProducesResponseType 
< 
DashboardStatsDto +
>+ ,
(, -
StatusCodes- 8
.8 9
Status200OK9 D
)D E
]E F
[  
ProducesResponseType 
( 
StatusCodes %
.% &!
Status401Unauthorized& ;
); <
]< =
public 

async 
Task 
< 
ActionResult "
<" #
DashboardStatsDto# 4
>4 5
>5 6
GetStats7 ?
(? @
CancellationToken@ Q
cancellationTokenR c
)c d
=>e g
Ok 

(
 
await 
_dashboardService "
." #
GetStatsAsync# 0
(0 1
cancellationToken1 B
)B C
)C D
;D E
[ 
HttpGet 
( 
$str 
) 
] 
[ 
	Authorize 
( 
Roles 
= $
AuthenticationExtensions /
./ 0
	AdminRole0 9
)9 :
]: ;
[    
ProducesResponseType   
<   
AdminOverviewDto   *
>  * +
(  + ,
StatusCodes  , 7
.  7 8
Status200OK  8 C
)  C D
]  D E
[!!  
ProducesResponseType!! 
(!! 
StatusCodes!! %
.!!% &!
Status401Unauthorized!!& ;
)!!; <
]!!< =
[""  
ProducesResponseType"" 
("" 
StatusCodes"" %
.""% &
Status403Forbidden""& 8
)""8 9
]""9 :
public## 

async## 
Task## 
<## 
ActionResult## "
<##" #
AdminOverviewDto### 3
>##3 4
>##4 5
GetAdminOverview##6 F
(##F G
CancellationToken##G X
cancellationToken##Y j
)##j k
=>##l n
Ok$$ 

($$
 
await$$ 
_dashboardService$$ "
.$$" #!
GetAdminOverviewAsync$$# 8
($$8 9
cancellationToken$$9 J
)$$J K
)$$K L
;$$L M
['' 
HttpGet'' 
('' 
$str'' 
)'' 
]'' 
[((  
ProducesResponseType(( 
<(( 
MyOverviewDto(( '
>((' (
(((( )
StatusCodes(() 4
.((4 5
Status200OK((5 @
)((@ A
]((A B
[))  
ProducesResponseType)) 
()) 
StatusCodes)) %
.))% &!
Status401Unauthorized))& ;
))); <
]))< =
public** 

async** 
Task** 
<** 
ActionResult** "
<**" #
MyOverviewDto**# 0
>**0 1
>**1 2
GetMyOverview**3 @
(**@ A
CancellationToken**A R
cancellationToken**S d
)**d e
=>**f h
Ok++ 

(++
 
await++ 
_dashboardService++ "
.++" #
GetMyOverviewAsync++# 5
(++5 6
cancellationToken++6 G
)++G H
)++H I
;++I J
},, Â8
l/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Controllers/CategoriesController.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Controllers (
;( )
[		 
ApiController		 
]		 
[

 
Route

 
(

 
$str

 
)

 
]

 
[ 
	Authorize 

]
 
[ 
Produces 	
(	 

$str
 
) 
] 
[  
ProducesResponseType 
( 
StatusCodes !
.! "!
Status401Unauthorized" 7
)7 8
]8 9
public 
sealed 
class  
CategoriesController (
:) *
ControllerBase+ 9
{ 
private 
readonly 
ICategoryService %
_categoryService& 6
;6 7
public 
 
CategoriesController 
(  
ICategoryService  0
categoryService1 @
)@ A
{ 
_categoryService 
= 
categoryService *
??+ -
throw. 3
new4 7!
ArgumentNullException8 M
(M N
nameofN T
(T U
categoryServiceU d
)d e
)e f
;f g
} 
[ 
HttpGet 
] 
[  
ProducesResponseType 
< 
IReadOnlyList '
<' (
CategoryDto( 3
>3 4
>4 5
(5 6
StatusCodes6 A
.A B
Status200OKB M
)M N
]N O
public 

async 
Task 
< 
ActionResult "
<" #
IReadOnlyList# 0
<0 1
CategoryDto1 <
>< =
>= >
>> ?
GetAll@ F
(F G
CancellationTokenG X
cancellationTokenY j
)j k
=>l n
Ok 

(
 
await 
_categoryService !
.! "
GetAllAsync" -
(- .
cancellationToken. ?
)? @
)@ A
;A B
[ 
HttpPost 
] 
[ 
	Authorize 
( 
Roles 
= $
AuthenticationExtensions /
./ 0
	AdminRole0 9
)9 :
]: ;
[  
ProducesResponseType 
< 
CategoryDto %
>% &
(& '
StatusCodes' 2
.2 3
Status201Created3 C
)C D
]D E
[  
ProducesResponseType 
( 
StatusCodes %
.% &
Status403Forbidden& 8
)8 9
]9 :
[    
ProducesResponseType   
<   
ProblemDetails   (
>  ( )
(  ) *
StatusCodes  * 5
.  5 6
Status409Conflict  6 G
)  G H
]  H I
public!! 

async!! 
Task!! 
<!! 
ActionResult!! "
<!!" #
CategoryDto!!# .
>!!. /
>!!/ 0
Create!!1 7
(!!7 8
SaveCategoryRequest!!8 K
request!!L S
,!!S T
CancellationToken!!U f
cancellationToken!!g x
)!!x y
{"" 
var## 
category## 
=## 
await## 
_categoryService## -
.##- .
CreateAsync##. 9
(##9 :
request##: A
,##A B
cancellationToken##C T
)##T U
;##U V
return$$ 

StatusCode$$ 
($$ 
StatusCodes$$ %
.$$% &
Status201Created$$& 6
,$$6 7
category$$8 @
)$$@ A
;$$A B
}%% 
['' 
HttpPut'' 
('' 
$str'' 
)'' 
]'' 
[(( 
	Authorize(( 
((( 
Roles(( 
=(( $
AuthenticationExtensions(( /
.((/ 0
	AdminRole((0 9
)((9 :
]((: ;
[))  
ProducesResponseType)) 
<)) 
CategoryDto)) %
>))% &
())& '
StatusCodes))' 2
.))2 3
Status200OK))3 >
)))> ?
]))? @
[**  
ProducesResponseType** 
(** 
StatusCodes** %
.**% &
Status403Forbidden**& 8
)**8 9
]**9 :
[++  
ProducesResponseType++ 
<++ 
ProblemDetails++ (
>++( )
(++) *
StatusCodes++* 5
.++5 6
Status404NotFound++6 G
)++G H
]++H I
[,,  
ProducesResponseType,, 
<,, 
ProblemDetails,, (
>,,( )
(,,) *
StatusCodes,,* 5
.,,5 6
Status409Conflict,,6 G
),,G H
],,H I
public-- 

async-- 
Task-- 
<-- 
ActionResult-- "
<--" #
CategoryDto--# .
>--. /
>--/ 0
Update--1 7
(--7 8
int--8 ;
id--< >
,--> ?
SaveCategoryRequest--@ S
request--T [
,--[ \
CancellationToken--] n
cancellationToken	--o Ä
)
--Ä Å
=>
--Ç Ñ
Ok.. 

(..
 
await.. 
_categoryService.. !
...! "
UpdateAsync.." -
(..- .
id... 0
,..0 1
request..2 9
,..9 :
cancellationToken..; L
)..L M
)..M N
;..N O
[00 

HttpDelete00 
(00 
$str00 
)00 
]00 
[11 
	Authorize11 
(11 
Roles11 
=11 $
AuthenticationExtensions11 /
.11/ 0
	AdminRole110 9
)119 :
]11: ;
[22  
ProducesResponseType22 
(22 
StatusCodes22 %
.22% &
Status204NoContent22& 8
)228 9
]229 :
[33  
ProducesResponseType33 
(33 
StatusCodes33 %
.33% &
Status403Forbidden33& 8
)338 9
]339 :
[44  
ProducesResponseType44 
<44 
ProblemDetails44 (
>44( )
(44) *
StatusCodes44* 5
.445 6
Status404NotFound446 G
)44G H
]44H I
public55 

async55 
Task55 
<55 
IActionResult55 #
>55# $
Delete55% +
(55+ ,
int55, /
id550 2
,552 3
CancellationToken554 E
cancellationToken55F W
)55W X
{66 
await77 
_categoryService77 
.77 
DeleteAsync77 *
(77* +
id77+ -
,77- .
cancellationToken77/ @
)77@ A
;77A B
return88 
	NoContent88 
(88 
)88 
;88 
}99 
}:: Ò#
f/home/user/cohort-10-dotnet-20516-mahnoor/backend/src/TaskManagement.Api/Controllers/AuthController.cs
	namespace 	
TaskManagement
 
. 
Api 
. 
Controllers (
;( )
[		 
ApiController		 
]		 
[

 
Route

 
(

 
$str

 
)

 
]

 
[ 
Produces 	
(	 

$str
 
) 
] 
[ 
EnableRateLimiting 
( "
RateLimitingExtensions *
.* +

AuthPolicy+ 5
)5 6
]6 7
[  
ProducesResponseType 
< 
ProblemDetails $
>$ %
(% &
StatusCodes& 1
.1 2$
Status429TooManyRequests2 J
)J K
]K L
public 
sealed 
class 
AuthController "
:# $
ControllerBase% 3
{ 
private 
readonly 
IAuthService !
_authService" .
;. /
public 

AuthController 
( 
IAuthService &
authService' 2
)2 3
{ 
_authService 
= 
authService "
??# %
throw& +
new, /!
ArgumentNullException0 E
(E F
nameofF L
(L M
authServiceM X
)X Y
)Y Z
;Z [
} 
[ 
HttpPost 
( 
$str 
) 
] 
[  
ProducesResponseType 
< 
AuthResponse &
>& '
(' (
StatusCodes( 3
.3 4
Status201Created4 D
)D E
]E F
[  
ProducesResponseType 
< $
ValidationProblemDetails 2
>2 3
(3 4
StatusCodes4 ?
.? @
Status400BadRequest@ S
)S T
]T U
[  
ProducesResponseType 
< 
ProblemDetails (
>( )
() *
StatusCodes* 5
.5 6
Status409Conflict6 G
)G H
]H I
public 

async 
Task 
< 
ActionResult "
<" #
AuthResponse# /
>/ 0
>0 1
Register2 :
(: ;
RegisterRequest; J
requestK R
,R S
CancellationTokenT e
cancellationTokenf w
)w x
{ 
var 
response 
= 
await 
_authService )
.) *
RegisterAsync* 7
(7 8
request8 ?
,? @
cancellationTokenA R
)R S
;S T
return 

StatusCode 
( 
StatusCodes %
.% &
Status201Created& 6
,6 7
response8 @
)@ A
;A B
}   
[## 
HttpPost## 
(## 
$str## 
)## 
]## 
[$$  
ProducesResponseType$$ 
<$$ 
AuthResponse$$ &
>$$& '
($$' (
StatusCodes$$( 3
.$$3 4
Status200OK$$4 ?
)$$? @
]$$@ A
[%%  
ProducesResponseType%% 
<%% $
ValidationProblemDetails%% 2
>%%2 3
(%%3 4
StatusCodes%%4 ?
.%%? @
Status400BadRequest%%@ S
)%%S T
]%%T U
[&&  
ProducesResponseType&& 
<&& 
ProblemDetails&& (
>&&( )
(&&) *
StatusCodes&&* 5
.&&5 6!
Status401Unauthorized&&6 K
)&&K L
]&&L M
public'' 

async'' 
Task'' 
<'' 
ActionResult'' "
<''" #
AuthResponse''# /
>''/ 0
>''0 1
Login''2 7
(''7 8
LoginRequest''8 D
request''E L
,''L M
CancellationToken''N _
cancellationToken''` q
)''q r
{(( 
return)) 
Ok)) 
()) 
await)) 
_authService)) $
.))$ %

LoginAsync))% /
())/ 0
request))0 7
,))7 8
cancellationToken))9 J
)))J K
)))K L
;))L M
}** 
}++ 