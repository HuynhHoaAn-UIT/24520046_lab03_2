package vn.edu.uit.lab03_2_2;

import android.os.Bundle;
import android.util.Log;
import android.widget.ArrayAdapter;
import android.widget.ListView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;

import java.util.ArrayList;
import java.util.List;

public class MainActivity extends AppCompatActivity {
    private DatabaseHandler db;
    private List<Contact> contacts = new ArrayList<>();
    private final List<String> display = new ArrayList<>();
    private ArrayAdapter<String> adapter;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        db = new DatabaseHandler(this);

        // Chi them du lieu mau khi bang con trong
        if (db.getContactsCount() == 0) {
            Log.d("Insert: ", "Inserting ..");
            db.addContact(new Contact("Ravi", "9100000000"));
            db.addContact(new Contact("Srinivas", "9199999999"));
            db.addContact(new Contact("Tommy", "9522222222"));
            db.addContact(new Contact("Karthik", "9533333333"));
        }

        ListView lv = findViewById(R.id.lv_contact);
        adapter = new ArrayAdapter<>(this, R.layout.item_contact, display);
        lv.setAdapter(adapter);

        // Nhan giu de xoa contact
        lv.setOnItemLongClickListener((parent, view, position, id) -> {
            Contact c = contacts.get(position);
            db.deleteContact(c);
            Toast.makeText(this, "Da xoa: " + c.getName(), Toast.LENGTH_SHORT).show();
            refresh();
            return true;
        });

        refresh();
    }

    private void refresh() {
        contacts = db.getAllContacts();
        display.clear();
        for (Contact cn : contacts) {
            String log = cn.getName() + "\n" + cn.getPhoneNumber() + "  •  ID: " + cn.getID();
            Log.e("Name: ", log);
            display.add(log);
        }
        adapter.notifyDataSetChanged();
    }
}