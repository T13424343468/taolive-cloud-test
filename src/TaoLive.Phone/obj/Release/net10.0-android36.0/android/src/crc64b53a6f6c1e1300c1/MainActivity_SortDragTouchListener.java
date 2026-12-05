package crc64b53a6f6c1e1300c1;


public class MainActivity_SortDragTouchListener
	extends java.lang.Object
	implements
		mono.android.IGCUserPeer,
		android.view.View.OnTouchListener
{

	public MainActivity_SortDragTouchListener ()
	{
		super ();
		if (getClass () == MainActivity_SortDragTouchListener.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+SortDragTouchListener, TaoLive.Phone", "", this, new java.lang.Object[] {  });
		}
	}

	public MainActivity_SortDragTouchListener (android.view.View.OnTouchListener p0, crc64b53a6f6c1e1300c1.MainActivity p1)
	{
		super ();
		if (getClass () == MainActivity_SortDragTouchListener.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+SortDragTouchListener, TaoLive.Phone", "Android.Views.View+IOnTouchListener, Mono.Android:TaoLive.Phone.MainActivity, TaoLive.Phone", this, new java.lang.Object[] { p0, p1 });
		}
	}

	public boolean onTouch (android.view.View p0, android.view.MotionEvent p1)
	{
		return n_onTouch (p0, p1);
	}

	private native boolean n_onTouch (android.view.View p0, android.view.MotionEvent p1);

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
