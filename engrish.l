%{
/* engrish: filter text into Engrish (Debian #141997)
   flex -o lex.yy.c engrish.l && gcc -o engrish lex.yy.c -lfl */
%}
%option noyywrap
%%
"best regards"	fputs("from the bottom of my heard", yyout);
"Best regards"	fputs("From the bottom of my heard", yyout);
"glad"		fputs("gland", yyout);
"understand"	fputs("under stans", yyout);
"really"	fputs("raelly", yyout);
"don't"		fputs("no", yyout);
"Don't"		fputs("No", yyout);
"Wi-Fi"		fputs("Wi-fe", yyout);
.|\n		ECHO;
%%
int main(void) { yylex(); return 0; }
