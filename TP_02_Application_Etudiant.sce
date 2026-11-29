// Executer depuis le dossier contenant les deux fichiers Scilab.
clear; clc;
// Le script retrouve ses fichiers meme si le dossier courant est different.
chdir(get_absolute_file_path("TP_02_Application_Etudiant.sce"));
exec("TP_02_Outils_EDO.sci",-1);

function z=f_test(t,y)
    z=1;
endfunction
[t,y,c]=integrer_edo(f_test,0,1,2,10,"euler");
if max(abs(y-(2+t)))>1d-12 then error("Test constant echoue"); end
mprintf("Test constant Euler : OK, cout=%d\n",c);
meth_ctrl = ["euler","heun","rk4"]; coef_cout = [1 2 4];
for i = 1:3
    [tl, yl, cl] = integrer_edo(f_test, 0, 1, 2, 10, meth_ctrl(i));
    if tl(1)<>0 | abs(tl($)-1)>1d-12 then error("t0/tN incorrects : " + meth_ctrl(i)); end
    if size(tl,"*")<>11 then error("Longueur N+1 incorrecte : " + meth_ctrl(i)); end
    if cl<>coef_cout(i)*10 then error("Cout incorrect : " + meth_ctrl(i)); 
end
end
mprintf("Controles Q2 (t0, tN, longueur, couts) : OK\n");
function z=f_decay(t,y)
    z=-15*y;
endfunction
Ns=[5 10 20 40 80 160];
methodes=["euler", "heun", "rk4"]; // TODO : ajouter "heun" et "rk4" une fois completes.
resultats=[]; // methode_id : 1=euler, 2=heun, 3=rk4 (ordre fixe).
// Conserver cet ordre en ajoutant les methodes.
csvWrite([1;2;3],"TP2_methodes.csv",";",".","%d", ..
    "methode_id (1=euler, 2=heun, 3=rk4)");
for m=1:size(methodes,"*")
    E=zeros(1,size(Ns,"*")); cout=E;
    for j=1:size(Ns,"*")
        [t,y,c]=integrer_edo(f_decay,0,1,1,Ns(j),methodes(m));
        E(j) = max(abs(y - exp(-15 * t)));
        cout(j)=c;
    end
    for j=1:size(Ns,"*")
        p=%nan;
        if j<size(Ns,"*") then p=ordre_edo(E(j),E(j+1)); end
        resultats=[resultats; m Ns(j) 1/Ns(j) E(j) cout(j) p];
    end
end
csvWrite(resultats,"TP2_convergence.csv",";",".","%.12e", ..
    "methode_id;N;h;Emax;nfev;p_vers_ligne_suivante");
disp(resultats);
// Des NaN dans Emax signalent TODO A non termine.
// TODO B : tableau a budget egal (Euler 400, Heun 200, RK4 100 pas).
// TODO C : trajectoires et erreurs ; exclure NaN/zeros du trace log.
// CSV final : ajouter diagnostic stable/instable et ordre interpretable.
// Derniere ligne de chaque methode : p=NaN est normal (pas de suivant).

// Application thermique : un modele pedagogique, pas des mesures.
Cth=1000; H=10; P=100; Ta=20; theta0=20;
function z=f_therm(t,theta)
    z=(P-H*(theta-Ta))/Cth;
endfunction
function theta=theta_ref(t,Hval)
    eq=Ta+P/Hval;
    theta=eq+(theta0-eq)*exp(-Hval*t/Cth);
endfunction
diag_lignes = ["methode_id;N;h;Emax;nfev;p_vers_ligne_suivante;stabilite;interpretable"];
for idx_r = 1:size(resultats, 1)
    mid = resultats(idx_r, 1); Nv = resultats(idx_r, 2); hv = resultats(idx_r, 3);
    Ev = resultats(idx_r, 4); cv = resultats(idx_r, 5); pv = resultats(idx_r, 6);
    zv = -15 * hv; stab = "stable";
    if (mid==1 & abs(1+zv)>=1) | (mid==2 & abs(1+zv+zv^2/2)>=1) | ..
       (mid==3 & abs(1+zv+zv^2/2+zv^3/6+zv^4/24)>=1) then stab = "instable"; end
    interp = "oui";
    if stab == "instable" | isnan(pv) then interp = "non"; end
    diag_lignes($+1) = msprintf("%d;%d;%.6f;%.12e;%d;%.6f;%s;%s", mid, Nv, hv, Ev, cv, pv, stab, interp);
end
mputl(diag_lignes, "TP2_convergence.csv");
N_budget = [400, 200, 100];
mprintf("\n--- Comparaison a cout egal : 400 nfev (Q5) ---\n");
for m = 1:3
    [t, y, c] = integrer_edo(f_decay, 0, 1, 1, N_budget(m), methodes(m));
    Eb = max(abs(y - exp(-15 * t)));
    mprintf("%-5s (N=%3d, h=%.4f) : Emax = %.6e, nfev = %d\n", methodes(m), N_budget(m), 1/N_budget(m), Eb, c);
end
scf(0); clf();
couleurs = [2, 3, 5];
for m = 1:3
    idx = find(resultats(:, 1) == m & resultats(:, 4) > 0);
    plot2d(resultats(idx, 3), resultats(idx, 4), style=couleurs(m), logflag="ll");
    e = gce(); e.children(1).mark_style = m; e.children(1).mark_size = 6;
end
xtitle("Convergence sur y'' = -15y (t in [0,1])", "Pas h (adimensionne)", "Erreur maximale E_N");
legend(["Euler (ordre 1)", "Heun (ordre 2)", "RK4 (ordre 4)"], 4);
xs2png(0, "fig1_convergence.png");
