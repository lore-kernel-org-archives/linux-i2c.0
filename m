Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956648;
	b=ojWFLPPFhH4tNqVcQaQDSzdBWA3Rhls6OE1uYnE8RqCL+D2HMYQOIM8sjpqsmXWbVByZ
	 EVbstnXsKQecP4ymlrxdUsogKrwa0f1jrplXNRxCT8LHAiHvns+988Qe3V5qydmO2zcwR
	 Wl0xa8NxyXujak2zehYaztsIvgbRVlNdZtZZX9O+0kdIwv0liJYE70KXqfh17hJ9ROWlZ
	 IKMO2ocsygUGVbuVQOJNBTvnuj8CwhMkhQC4nTLtlsMCjXpI3XLZ5DyyzTNBCuh676bH3
	 N+t+YjrgB1Run1clR0BoIS968a5jMM10V8R3cJk6/W7vrxWvofpUtkpVx4KYYhynoCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956648;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G4VZgP9a8CxTDuUhXRQDmY9vfODwy23vImhVFLEWqcc=;
	b=qQZkXBsk2bUxD2cXq0HhCSd4ID3Km00iOGJGLzYx+DmMnd5MYii9NnFcj+OulY6SVzuN
	 z6mMnJL6W2yNQ4j/sPsf4Ujfm8MiESZS0ljfaR63BLUWgG5+6SFCrcifov+U6lG/a/OM9
	 qWeZbNaVDZ1jTPS1+Vro+HkKm57USqZSUrn6mRXBinFNbvSYj/4jkw42V7176FSpiEllv
	 VqL/s2+mYyUd8IpuQS+DLzZHDwj96O3gWNScnWub9k6in2hXnqYf64sgV9p7Ibcq/4iPL
	 qJ/e74v8XUuiImkbKK2Uin4e89OHCnKc6sKZ0cVtpjnK1yi80SzWXn6g5VN+Wx977Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuPWaiFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B929D606A32D;
	Fri, 11 Dec 2026 02:37:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuPWaiFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C54A1F0092B;
	Fri, 11 Dec 2026 02:37:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796956648;
	bh=G4VZgP9a8CxTDuUhXRQDmY9vfODwy23vImhVFLEWqcc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AuPWaiFYIQyQqgtpGd0AQuSnW7TlIj1V/1A51Nq+1U9+h80GcHUU7n1eWBTz5kafz
	 k+I+0IS+OGs4j+d8ZFOTfsbgKTyKuWiAS9FoC9N0gUbCtpDRAhfEmgb7oC9pJfNelu
	 kOPS6NmfmXHKZqHrXrSqjh5b126j5ClCVdTDabUeK9DL54LQTdAG0Sq/Xyron9HbVy
	 Tep6MVUl2g/ixeknQMkuetAYnZKuWGmXia7wPJwlO8SY5T8Hh5CxYdyZQE8pkrJuzd
	 1e4J37g14IYN0f8LO2x439T6iPDwT0gVTx2zpIQWxhyjeTiExzw0jfRROGg/FiZMgf
	 7T44Yuo1LDp8g==
Subject:
 Re: [PATCH net-next v5] mctp i2c: add sysfs control for mux child netdevs
From: netdev-bot+sashiko@kernel.org
To: kenny_hsieh@jabil.com
Cc: netdev@vger.kernel.org, jk@codeconstruct.com.au, matt@codeconstruct.com.au,
 andi.shyti@kernel.org, peda@lysator.liu.se, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 02:37:27 +0000
Message-ID: <179695664700.3148.9497385110733348777@kernel.org>
In-Reply-To: <20261208023659.2221949-1-kenny_hsieh@jabil.com>
References: <20261208023659.2221949-1-kenny_hsieh@jabil.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-i2c@vger.kernel.org
List-Id: <linux-i2c.vger.kernel.org>
List-Post: <mailto:linux-i2c@vger.kernel.org>
List-Help: <mailto:linux-i2c+help@vger.kernel.org>
List-Subscribe: <mailto:linux-i2c+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-i2c+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-i2c+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] A netdev added through the new sysfs attribute can be left
  behind when its adapter is deleted.
- [Medium] mctp i2c: mctp_i2c_mod_exit() unregisters notifier before
  i2c_del_driver()
- [Medium] mctp i2c: add_mctp_controller races failing device_add() of
  adapter
- [Low] The commit message says two of its changes close races between
  the probe walk and the bus notifier that already exist: "Both changes…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the -EINVAL
  message in mctp_i2c_add_netdev() passes the wrong arguments.

--

mctp i2c: add sysfs control for mux child netdevs

This adds write-only add_mctp_controller and remove_mctp_controller
attributes to the mctp-i2c-controller device. Userspace can use them to
create or remove an MCTP netdev for any bus in the controller's mux tree,
including busses without the "mctp-controller" devicetree property. The
patch also makes mctp_i2c_add_netdev() skip adapters that already have a
netdev, and handles BUS_NOTIFY_REMOVED_DEVICE in the bus notifier.

> mctp_i2c_add_netdev() now skips an adapter that already has a netdev.
> An adapter can be reached twice: by the probe walk and then by its own
> add notifier, or by a sysfs write that lands before that notifier.
> The notifier also handles BUS_NOTIFY_REMOVED_DEVICE, since the probe
> walk or a sysfs write can add a netdev after BUS_NOTIFY_DEL_DEVICE.
> Both changes also close races between the probe walk and the notifier
> that predate this patch.

[Severity: Low]
Should these two fixes be split out and sent to net with a Fixes: tag?

Both races look real in the current code.

For the first one, mctp_i2c_probe() walks the bus with i2c_for_each_dev()
while holding driver_clients_lock. device_add() puts the adapter on the
bus klist in bus_add_device() before it sends BUS_NOTIFY_ADD_DEVICE. So
the probe walk and mctp_i2c_notify_add() can both attach the same
adapter. When the probing task and the task adding the adapter are in
different network namespaces, the two mctpi2c<nr> names don't collide,
and one adapter ends up with two midevs.

For the second one, device_del() sends BUS_NOTIFY_DEL_DEVICE before it
calls bus_remove_device(). In that window the probe walk can still find
the adapter and add a netdev after mctp_i2c_notify_del() has already run.
That midev holds get_device(&adap->dev), so i2c_del_adapter() then blocks
waiting on adap->dev_released.

Both races come from the probe walk added in commit f5b8abf9fc3d ("mctp
i2c: MCTP I2C binding driver"). The fixes are part of a net-next feature
patch that adds a new sysfs ABI and carries no Fixes: tag, so they won't
reach net or stable as things stand.

> diff --git a/drivers/net/mctp/mctp-i2c.c b/drivers/net/mctp/mctp-i2c.c
> index ef095028143a8..968284079905c 100644
> --- a/drivers/net/mctp/mctp-i2c.c
> +++ b/drivers/net/mctp/mctp-i2c.c

[ ... ]

> @@ -912,6 +930,9 @@ static int mctp_i2c_add_netdev(struct mctp_i2c_client *mcli,
>  	}
>  
>  	WARN_ON(!mutex_is_locked(&driver_clients_lock));
> +	if (mctp_i2c_find_dev(mcli, adap))
> +		return 0;
> +

[Severity: Low]
This is a pre-existing issue and wasn't introduced by this patch. The
-EINVAL message just above this point in mctp_i2c_add_netdev() seems to
pass the wrong arguments:

	root = mux_root_adapter(adap);
	if (root != mcli->client->adapter) {
		dev_err(&mcli->client->dev,
			"I2C adapter %s is not a child bus of %s\n",
			mcli->client->adapter->name, root->name);
		return -EINVAL;
	}

Should the arguments be (adap->name, mcli->client->adapter->name)? As
written, the message never names the rejected adapter, and the second
name is adap's own root rather than the controller's bus.

Every current caller, including the new mctp_i2c_find_named(), checks
the root before calling, so the message can't be reached today.

[ ... ]

> @@ -1113,6 +1125,79 @@ static void mctp_i2c_remove(struct i2c_client *client)

[ ... ]

> +static ssize_t mctp_i2c_controller_write(struct device *dev, const char *buf,
> +					 size_t count, bool add)
> +{
> +	struct mctp_i2c_client *mcli = i2c_get_clientdata(to_i2c_client(dev));

[ ... ]

> +	if (add && mctp_i2c_find_dev(mcli, adap))
> +		rc = -EEXIST;
> +	else if (add)
> +		rc = mctp_i2c_add_netdev(mcli, adap);

[Severity: Medium]
Can this lookup return an adapter whose device_add() then fails?

i2c_register_adapter() calls device_add(&adap->dev), which puts the
adapter on the i2c_bus_type klist in bus_add_device() before it calls
dpm_sysfs_add(). A write to add_mctp_controller in that window finds
the adapter here. mctp_i2c_add_netdev() then takes a reference with
get_device(&adap->dev) in mctp_i2c_midev_init() and registers ndev
with &adap->dev as its parent.

If dpm_sysfs_add() fails, for example with -ENOMEM, device_add()
unwinds through DPMError: bus_remove_device(), kobject_del(), then
kfree(dev->p) and dev->p = NULL. That path doesn't send
BUS_NOTIFY_DEL_DEVICE or BUS_NOTIFY_REMOVED_DEVICE, which only come
from device_del(), so mctp_i2c_notify_del() never runs for it.

If mctp_i2c_add_netdev() finished first, the midev and ndev keep
their references on adap->dev, and i2c_register_adapter() blocks
forever in wait_for_completion(&adap->dev_released) at err_put_adap.
remove_mctp_controller can't clean it up either, since the adapter is
off the bus by then and bus_find_device_by_name() fails, so the write
returns -ENODEV. Only unbinding the controller releases it.

If the two overlap instead, device_add(&ndev->dev) can reach the
klist_add_tail() on parent->p->klist_children while adap->dev.p is
being freed or is already NULL.

The probe walk in mctp_i2c_probe() had a similar window for adapters
with the mctp-controller property, but only while probing. The sysfs
path opens it for any adapter in the mux tree at any time.

Is there a way to limit the write to adapters that have finished
registering, for instance ones the notifier has already seen with
BUS_NOTIFY_ADD_DEVICE?

[Severity: Medium]
Does mctp_i2c_mod_exit() need to call i2c_del_driver() before
bus_unregister_notifier() now?

The new attribute relies on mctp_i2c_notifier, and on the new
BUS_NOTIFY_REMOVED_DEVICE case in particular, to serialize a write
against device_del() of a mux child adapter through
driver_clients_lock. But mctp_i2c_mod_exit() unregisters the notifier
first and only then calls i2c_del_driver(). The dev_groups attributes
stay writable until i2c_del_driver() gets to driver_detach() ->
device_remove() -> device_remove_groups(), and a bound controller
holds no reference on the module.

So during rmmod, this can happen:

  - mctp_i2c_controller_write() takes driver_clients_lock, finds a
    mux child adapter with mctp_i2c_find_named() and calls
    mctp_i2c_add_netdev(). mctp_register_netdev() ends up in
    device_add(&ndev->dev) with &adap->dev as parent, which creates
    the net class directory under the adapter. sysfs_create_dir_ns()
    reads adap->dev.kobj.sd without taking a reference and hands it
    to kernfs_create_dir_ns(), which allocates before it calls
    kernfs_get(parent).

  - i2c_del_adapter() on that channel runs device_del(&adap->dev).
    With the notifier gone, neither DEL_DEVICE nor REMOVED_DEVICE
    waits on driver_clients_lock, so it goes straight on to
    kobject_del(), which removes the directory and drops the last
    references on its kernfs_node.

The device reference the write holds on adap->dev doesn't pin
adap->dev.kobj.sd. Depending on timing, __kernfs_new_node() either
uses a freed kernfs_node, or kernfs_get() warns on a zero count and
takes it 0 -> 1 -> 0, which queues a second kernfs_free_rcu() for the
same node.

This needs CAP_SYS_MODULE and CAP_NET_ADMIN and a narrow window, and
the same ordering already existed for an in-flight mctp_i2c_probe().
But the new attribute makes it reachable from any bound controller at
any time, not only at probe.

Would it work to call i2c_del_driver() before
bus_unregister_notifier() in mctp_i2c_mod_exit(), and
bus_register_notifier() before i2c_add_driver() in
mctp_i2c_mod_init(), so the notifier is in place for as long as the
attributes exist?

[Severity: Medium]
If two mctp-i2c-controller clients are bound on the same root adapter,
can a netdev added here be left behind when its adapter is deleted?

Nothing stops a second controller from binding on the same root.
mctp_i2c_new_client() doesn't check for one, and neither does
i2c_slave_register(). Some adapters accept the second slave:
npcm_i2c_reg_slave() just sets bus->slave = client.

Each controller gets its own mcli, and mctp_i2c_probe() list_add()s the
newest one at the head of driver_clients.

This write attaches the netdev to the mcli of the device that was
written to. But mctp_i2c_notify_del() stops at the first mcli on the
root:

	list_for_each_entry(mcli, &driver_clients, list) {
		if (mcli->client->adapter == root) {
			mctp_i2c_remove_netdev(mcli, adap);
			break;
		}
	}

If that first mcli doesn't own the netdev, mctp_i2c_find_dev() returns
NULL and nothing is removed. This applies to both BUS_NOTIFY_DEL_DEVICE
and the new BUS_NOTIFY_REMOVED_DEVICE.

For example, probe controller B, then controller A, so A is at the head
of the list. Then run:

  echo i2c-30 > /sys/bus/i2c/devices/<B>/add_mctp_controller

and delete i2c-30. The leftover midev still holds the reference taken by
get_device(&adap->dev) in mctp_i2c_midev_init(). So i2c_del_adapter()
waits forever on adap->dev_released, and the netdev and its tx kthread
stay around until B is unbound.

A similar case already exists for channels with the devicetree property,
but the sysfs path makes it reachable for any channel.

Could mctp_i2c_notify_del() call mctp_i2c_remove_netdev() for every mcli
on the root, instead of only the first one?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208023659.2221949-1-kenny_hsieh%40jabil.com
