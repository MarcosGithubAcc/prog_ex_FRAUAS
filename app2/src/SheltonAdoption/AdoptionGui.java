package SheltonAdoption;

import javax.swing.*;

import main.Initial;

import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

public class AdoptionGui extends JFrame{
    private JPanel windowPanel;
    private JButton LogOutButton;
    private JButton ShowFamilieButton;
    private JButton ShowAnimalsButton;
    private JButton SearchButton;

    Initial in = new Initial();

    public AdoptionGui() {
        setDefaultCloseOperation(EXIT_ON_CLOSE);

        ShowFamilieButton.addActionListener(e -> {
            setVisible(false);
            dispose();
            in.StarFamilieGui();
        });

        ShowAnimalsButton.addActionListener(e -> {
            setVisible(false);
            dispose();
            in.StarAnimalsGui();
        });

        SearchButton.addActionListener(e -> {
            setVisible(false);
            dispose();
            in.StarRechercheGui();
        });
        LogOutButton.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                setVisible(true);
                dispose();
                in.StartloginUI();
            }
        });
    }



    public JPanel getWindowPanel(){
        return windowPanel;
    }
}
