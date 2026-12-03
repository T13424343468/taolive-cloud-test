package crc64498e9bc45e39a552;


public class WifiAssist_WatchCallback
	extends android.net.ConnectivityManager.NetworkCallback
	implements
		mono.android.IGCUserPeer
{

	public WifiAssist_WatchCallback ()
	{
		super ();
		if (getClass () == WifiAssist_WatchCallback.class) {
			mono.android.TypeManager.Activate ("TaoLive.Tv.WifiAssist+WatchCallback, TaoLive.Tv", "", this, new java.lang.Object[] {  });
		}
	}

	public WifiAssist_WatchCallback (int p0)
	{
		super ();
		if (getClass () == WifiAssist_WatchCallback.class) {
			mono.android.TypeManager.Activate ("TaoLive.Tv.WifiAssist+WatchCallback, TaoLive.Tv", "Android.Net.TransportType, Mono.Android", this, new java.lang.Object[] { p0 });
		}
	}

	public void onAvailable (android.net.Network p0)
	{
		n_onAvailable (p0);
	}

	private native void n_onAvailable (android.net.Network p0);

	public void onLost (android.net.Network p0)
	{
		n_onLost (p0);
	}

	private native void n_onLost (android.net.Network p0);

	private java.util.ArrayList refList;
	public void monodroidAddReference (java.lang.Object obj)
	{
		if (refList == null)
			refList = new java.util.ArrayList ();
		refList.add (obj);
	}

	public void monodroidClearReferences ()
	{
		if (refList != null)
			refList.clear ();
	}
}
