package crc64b53a6f6c1e1300c1;


public class MainActivity_PipLayoutWatcher
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.view.ViewTreeObserver.OnGlobalLayoutListener
{

	public MainActivity_PipLayoutWatcher ()
	{
		super ();
		if (getClass () == MainActivity_PipLayoutWatcher.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+PipLayoutWatcher, TaoLive.Phone", "", this, new java.lang.Object[] {  });
		}
	}

	public MainActivity_PipLayoutWatcher (crc64b53a6f6c1e1300c1.MainActivity p0)
	{
		super ();
		if (getClass () == MainActivity_PipLayoutWatcher.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+PipLayoutWatcher, TaoLive.Phone", "TaoLive.Phone.MainActivity, TaoLive.Phone", this, new java.lang.Object[] { p0 });
		}
	}

	public void onGlobalLayout ()
	{
		n_onGlobalLayout ();
	}

	private native void n_onGlobalLayout ();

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
