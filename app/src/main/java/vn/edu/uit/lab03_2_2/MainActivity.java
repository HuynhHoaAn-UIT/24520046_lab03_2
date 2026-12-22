package vn.edu.uit.lab03_2_2;

import android.os.Bundle;
import android.util.Log;
import android.widget.ArrayAdapter;
import android.widget.ListView;
import android.app.Activity;

import java.util.ArrayList;
import java.util.List;

public class MainActivity extends Activity {
    private DatabaseHandler db;
    private List<Contact> contacts;
    private final List<String> display = new ArrayList<>();
    private ArrayAdapter<String> adapter;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        db = new DatabaseHandler(this);

        ListView lv = findViewById(R.id.lv_contact);
        adapter = new ArrayAdapter<>(this, R.layout.item_contact, display);
        lv.setAdapter(adapter);

        // Nhan giu de xoa contact
        lv.setOnItemLongClickListener((parent, view, position, id) -> {
            Contact c = contacts.get(position);
            db.deleteContact(c);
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
            Log.d("Contact", log);
            display.add(log);
        }
        adapter.notifyDataSetChanged();
    }
}
