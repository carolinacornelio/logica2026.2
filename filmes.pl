%  SISTEMA DE RECOMENDACAO DE FILMES EM PROLOG
%  Disciplina: Logica para Ciencia da Computacao


%  1. BASE DE CONHECIMENTO (FATOS)


% filme(Titulo, Genero, Classificacao, Ano, Nota)
filme(toy_story,animacao,0,1995,8.3).
filme(shrek,animacao,0,2001,7.9).
filme(matrix,ficcao,14,1999,8.7).
filme(interestelar,ficcao,10,2014,8.7).
filme(um_lugar_silencioso,terror,14,2018,7.5).
filme(vingadores_ultimato,acao,12,2019,8.4).
filme(john_wick,acao,16,2014,7.4).
filme(la_la_land,romance,0,2016,8.0).
filme(de_volta_para_o_futuro,aventura,0,1985,8.5).
filme(se_beber_nao_case,comedia,16,2009,7.7).
filme(nanny_mcphee,comedia,0,2005,7.0).
filme(jogos_vorazes,ficcao,14,2012,7.2).
filme(panico,terror,16,1996,7.4).
filme(o_amor_nao_tira_ferias,romance,12,2006,6.9).
filme(verity,suspense,16,2026,6.5).
filme(about_time,romance,14,2013,7.8).
filme(como_treinar_seu_dragao,animacao,0,2010,8.1).
filme(o_diabo_veste_prada,comedia,10,2006,6.9).
filme(barbie,comedia,12,2023,6.8).
filme(a_empregada,suspense,16,2025,6.7).


% user (Nome, Idade)
user(natalia,14).
user(carol,16).
user(fernanda,19).
user(nathanni,13).
user(sabrina,19).
user(laura,15).
user(luan,22).
user(vitoria,11).
user(guilherme,17).
user(deyvison,8).

% gosta (Nome,GeneroFav)
gosta(natalia,terror).
gosta(natalia,animacao).
gosta(carol,romance).
gosta(carol,suspense).
gosta(fernanda,aventura).
gosta(fernanda,animacao).
gosta(nathanni,suspense).
gosta(nathanni,romance).
gosta(sabrina,aventura).
gosta(luan,ficcao).
gosta(luan,acao).
gosta(vitoria,comedia).
gosta(guilherme,terror).
gosta(guilherme,acao).
gosta(deyvison,comedia).

% assistiu (Nome, Filme) 
assistiu(natalia,um_lugar_silencioso).
assistiu(carol,about_time).
assistiu(fernanda,de_volta_para_o_futuro).
assistiu(guilherme,vingadores_ultimato).
assistiu(luan,john_wick).

%  2. REGRAS LOGICAS

% Regra 1: recomenda um filme se a pessoa gosta do genero e tem idade pra ver
recomendado(Pessoa, Filme) :-
  gosta(Pessoa, Genero),
  filme(Filme, Genero, Classificacao, _, _),
  user(Pessoa, Idade),
  Idade >= Classificacao.

% Regra 2: um filme eh classico se foi lancado antes de 2000
classico(Filme) :-
  filme(Filme, _, _, Ano, _),
  Ano < 2000.

% Regra 3: um filme eh excelente se essa nota for maior ou igual a 8 
excelente(Filme) :-
  filme(Filme, _, _, _, Nota),
  Nota >= 8.

% Regra 4: um filme eh para familia se tiver classificacao livre 
para_familia(Filme) :-
  filme(Filme, _, 0, _, _).

% Regra 5: dois filmes sao parecidos se tiverem o mesmo genero
parecidos(Filme1,Filme2) :-
  filme(Filme1, Genero, _, _, _),
  filme(Filme2, Genero, _, _, _),
  Filme1 \= Filme2.

% Regra 6: recomenda filmes excelentes se a pessoa gosta do genero e tem idade para ver
recomendado_premium(Pessoa, Filme):-
  recomendado(Pessoa, Filme),
  excelente(Filme).

% Regra 7: recomenda filmes que a pessoa gosta do genero, tem idade e nunca assistiu
nao_visto(Pessoa, Filme) :-
  recomendado(Pessoa, Filme),
  \+ assistiu(Pessoa, Filme).

% Regra 8: as duas gostam do genero e tem idade para ver
para_assistir_juntos(P1, P2, Filme) :-
  recomendado(P1, Filme),
  recomendado(P2, Filme),
  P1 \= P2.

%  3. PREDICADOS DE CONSULTA
% Lista todas as recomendacoes novas de uma pessoa (gosta do genero, tem idade e ainda nao assistiu)
lista_recomendacoes(Pessoa, Lista) :-
  findall(Filme, nao_visto(Pessoa, Filme), Lista).

% Lista todos os filmes de um genero
filmes_do_genero(Genero, Lista) :-
  findall(Filme, filme(Filme, Genero, _, _, _), Lista).

% Conta quantos filmes existem em um genero
quantos_filmes(Genero, Qtd) :-
  filmes_do_genero(Genero, Lista),
  length(Lista, Qtd).

% Lista todos os filmes classicos (lancados antes de 2000)
filmes_classicos(Lista) :-
  findall(Filme, classico(Filme), Lista). 

% Lista os pares de pessoas que podem assistir a um filme juntas
pares_para_assistir(Filme, Pares) :- 
  findall(P1-P2,
         (para_assistir_juntos(P1, P2, Filme), P1 @< P2),
         Pares).
  
