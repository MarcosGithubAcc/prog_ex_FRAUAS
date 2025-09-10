package main;

import SheltonAdoption.*;
import loguigui.login;

public class Initial {

    /* Start Application  */
    public void StartloginUI(){
        login lo = new login();
        lo.setContentPane(lo.getLoginWindowPanel());
        lo.setTitle("Shelton Adoption Management");
        lo.setSize(650, 600);
        lo.setLocationRelativeTo(null);
        lo.setVisible(true);
    }

    /* Start Adoption */

    public void StarAdoptionGui(){
        AdoptionGui an = new AdoptionGui();
        an.setContentPane(an.getWindowPanel());
        an.setTitle("Welcom");
        an.setSize(650, 600);
        an.setLocationRelativeTo(null);
        an.setVisible(true);
    }

    /* Start Familie */

    public void StarFamilieGui(){
       FamilieGui fa = new FamilieGui();
        fa.setContentPane(fa.getWindowPanel());
        fa.setTitle("All User");
        fa.setSize(650, 600);
        fa.setLocationRelativeTo(null);
        fa.setVisible(true);
    }

    /* Start Animals */

    public void StarAnimalsGui(){
        AnimalsGui ani = new AnimalsGui();
        ani.setContentPane(ani.getWindowPanel());
        ani.setTitle("All Animals");
        ani.setSize(650, 600);
        ani.setLocationRelativeTo(null);
        ani.setVisible(true);
    }

    /* Start Recherche */

    public void StarRechercheGui(){
        Request re = new Request();
        re.setContentPane(re.getWindowsPanel());
        re.setTitle("Welcome");
        re.setSize(650, 600);
        re.setLocationRelativeTo(null);
        re.setVisible(true);
    }

    public void StarAddHundGui(){
        AddHundGui add = new AddHundGui();
        add.setContentPane(add.getWindowsPanel());
        add.setTitle("Add Dog");
        add.setSize(650, 600);
        add.setLocationRelativeTo(null);
        add.setVisible(true);
    }

    public void StarShowDogGui(){
        ShowDogGui sh = new ShowDogGui();
        sh.setContentPane(sh.getWindowsPanel());
        sh.setTitle("Welcome");
        sh.setSize(650, 600);
        sh.setLocationRelativeTo(null);
        sh.setVisible(true);
    }

    public void StarEditDogGui(){
        EditDogGui edi = new EditDogGui();
        edi.setContentPane(edi.getWindowPanel());
        edi.setTitle("Welcome");
        edi.setSize(650, 600);
        edi.setLocationRelativeTo(null);
        edi.setVisible(true);
    }

    public void StarUpdateDogGui(){
        UpdateDogGui up = new UpdateDogGui();
        up.setContentPane(up.getWindowsPanel());
        up.setTitle("Welcome");
        up.setSize(650, 600);
        up.setLocationRelativeTo(null);
        up.setVisible(true);
    }

    public void StarArchivDogGui(){
        ArchiveDogGui arc = new ArchiveDogGui();
        arc.setContentPane(arc.getWindowsPanel());
        arc.setTitle("Welcome");
        arc.setSize(650, 600);
        arc.setLocationRelativeTo(null);
        arc.setVisible(true);
    }

    public void StarSuprimerDogGui(){
        DeleteDoggui sup = new DeleteDoggui();
        sup.setContentPane(sup.getWindowPanel());
        sup.setTitle("Welcome");
        sup.setSize(650, 600);
        sup.setLocationRelativeTo(null);
        sup.setVisible(true);
    }


}
