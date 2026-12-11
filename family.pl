% ==========================================
% SECTION 1: DATABASE
% ==========================================

male(william).
male(harry).
male(charles).
male(george).
male(philip).
male(edward).
male(james).

female(diana).
female(camilla).
female(elizabeth).
female(louise).

parent(charles,william).
parent(diana,william).
parent(charles,henry).
parent(diana,henry).
parent(edward,louise).
parent(sophie,louise).
parent(edward,james).
parent(sophie,james).
parent(elizabeth,charles).
parent(philip,charles).
parent(elizabeth,edward).
parent(philip,edward).
parent(george,elizabeth).
parent(charles,x_22002146).
parent(camilla,x_22002146).
parent(charles,y_22002146).
parent(camilla,y_22002146).

wife(diana,charles).
wife(camilla,charles).
wife(sophie,edward).
wife(elizabeth,philip).

% ==========================================
% SECTION 2: RULES DEFINITION
% ==========================================
% 1. Husband rule
husband(Man, Woman) :-
    wife(Woman, Man).

% 2. Person rule
person(P) :-
    male(P).
person(P) :-
    female(P).

% 3. Mother and Father rules
mother(Mother, Child) :-
    female(Mother),
    parent(Mother, Child).

father(Father, Child) :-
    male(Father),
    parent(Father, Child).

% 4. Sibling rule
sibling(Sibling1, Sibling2, Parent) :-
    parent(Parent, Sibling1),
    parent(Parent, Sibling2),
    Sibling1 \= Sibling2.

% 5. Brother rule
brother(Brother, Person) :-
    male(Brother),
    sibling(Brother, Person, _).

% 6. Ancestor rule (recursive)
ancestor(Predecessor, Successor) :-
    parent(Predecessor, Successor).
ancestor(Predecessor, Successor) :-
    parent(Predecessor, Intermediate),
    ancestor(Intermediate, Successor).