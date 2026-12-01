package crc64b53a6f6c1e1300c1;


public class MainActivity_TabIndicatorDrawable
	extends android.graphics.drawable.Drawable
	implements
		mono.android.IGCUserPeer
{

	public MainActivity_TabIndicatorDrawable ()
	{
		super ();
		if (getClass () == MainActivity_TabIndicatorDrawable.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+TabIndicatorDrawable, TaoLive.Phone", "", this, new java.lang.Object[] {  });
		}
	}

	public MainActivity_TabIndicatorDrawable (boolean p0)
	{
		super ();
		if (getClass () == MainActivity_TabIndicatorDrawable.class) {
			mono.android.TypeManager.Activate ("TaoLive.Phone.MainActivity+TabIndicatorDrawable, TaoLive.Phone", "System.Boolean, System.Private.CoreLib", this, new java.lang.Object[] { p0 });
		}
	}

	public void draw (android.graphics.Canvas p0)
	{
		n_draw (p0);
	}

	private native void n_draw (android.graphics.Canvas p0);

	public void setAlpha (int p0)
	{
		n_setAlpha (p0);
	}

	private native void n_setAlpha (int p0);

	public void setColorFilter (android.graphics.ColorFilter p0)
	{
		n_setColorFilter (p0);
	}

	private native void n_setColorFilter (android.graphics.ColorFilter p0);

	public int getOpacity ()
	{
		return n_getOpacity ();
	}

	private native int n_getOpacity ();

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
