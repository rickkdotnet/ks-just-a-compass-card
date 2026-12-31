package local.compass;
import java.util.Map;
import me.jxl.kiosk.plugins.KioskPlugin;
import me.jxl.kiosk.plugins.PluginHost;
public final class CompassPlugin implements KioskPlugin {
    public void start(PluginHost host, Map<String,Object> settings) {}
    public void configure(Map<String,Object> settings) {}
    public void execute(String command, Map<String,Object> args) {}
    public void onEvent(String event, Map<String,Object> data) {}
    public void stop() {}
}
