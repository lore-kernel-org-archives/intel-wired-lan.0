Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE11606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 08:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=cEZx7R+A;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrZ/oZ34
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 37B6180A06;
	Fri, 11 Dec 2026 08:17:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 125Se345fucm; Fri, 11 Dec 2026 08:17:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2D4F280A83
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796977020;
	b=iMsQ/yMp7t66N9cJexnU0XiBdzTQ6DS0F8+lIrALDYAURWlCE2LHQyMwOpVicc/PLHoJ
	 IiCnxR8s0PMsahQ72hBjsimZ2BrONFWhKcJD13088Ljf5HJM/OYaTtFIoqk7P4EWCJvI/
	 nrnfPi5mIdv08g8DAsG/TZbYINYRHp/S2C9Cpm+486zCtpauVB3akSqTPO65seWuVycy8
	 WIktXNs/7Ut8SCY71v5GVWJ5jnknfjGy4UK2a+CurjrStljLCQ0ZJ65gfVrwyAeYTsf7u
	 L6Gh7ULkyDVJXTxUzvHRQBrrNfCz+p3tK74ymCdSTv3VwXTUElDiesMLSuaEPUHmomQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796977020;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=0FG53b0mJ346tV09HRwRwXDBTzFQTePMdqSsMVQcLM0=;
	b=gtUdmk7/4/Kq4FH5u6W5LQXIr+yfZhhfaO+oKYKBsiuJ4zLZc2dB8mOSuglo0KcGUdmN
	 aKy9rIsUAPRRzqpE5hh40iynsZ3zu4hnFA92mDfexfapA1xVNOOug7v4xGls6F/irvJJR
	 y0e4Im7fiuJc+l9/CSZRMIcRHvqBlMD81Q3L6q8/NoMspMcepp0T06SGPfJIABffQiW26
	 cf9sTEGbpFdl4dNGcD7LZzPZYJNZ4fiiGqMk2fEdW2OKm8JZJlfPFn0HlamRkEZ6GHFUP
	 pJB0k3qCPkJcbozkFMigqH6EAUebAiTVyw5pmmBfqBBxKibF/akPKii+GE4mLljkAXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XrZ/oZ34";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796977020;
	bh=0FG53b0mJ346tV09HRwRwXDBTzFQTePMdqSsMVQcLM0=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=cEZx7R+AjD4eDXzmlse4u6vjsUng5rv1h/TJPdvs10eDA2kW6lH6CePf6GHOcWS62
	 +ow3mHdZaZ4sxrrjJwNe1VC9gWHBhBFkzsULhp0n7/hEr4F7LzUHEpYGRhvLH1xEgc
	 4pK1U/3LpMpGb9DeXHQb5xU6k065RRStuz29prF2vBZdS1bUhkaANBVZ+ajHOH65Au
	 QmPRE/jqfEHjJ1hI4WfXwk2uxMSQTVTlstgIYIfGL1NtVxWnmKFvLNaiWSdYeQAFbZ
	 M9ovAGa7d2DXCWWlN6/rfLoHjrdrMXZP1wnJcwrfShuxPoNEHy2D43J6xIRvIXU87m
	 dWHFReeAmedgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D4F280A83;
	Fri, 11 Dec 2026 08:17:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 22EB1372
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:16:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0950980A83
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:16:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RqhdFHeZG8vn for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 08:16:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CDE5580A06
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=XrZ/oZ34
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CDE5580A06
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 08:16:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C2805605DF;
 Fri, 11 Dec 2026 08:16:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 640161F0093B;
 Fri, 11 Dec 2026 08:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796977014;
 bh=0FG53b0mJ346tV09HRwRwXDBTzFQTePMdqSsMVQcLM0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XrZ/oZ34HwtHkGHcYYo5WXnPPJ0ofzKXC1qspK1gfPkirhhVSRGXbVxNH8iDuf9Wp
 82KVx3md3Gs54DGbk9f148bh5N771xlO1Kquqlu3NgoC5IhXQHEs4agUGcIYz3+z/7
 nZ4c7LeX89NtFNqmqKWrlh6fvagcgnp2+K2DfwmyTbeBfQqo9YFkm3O3HinOz3xIk3
 bXXIuWNDJzUdaWBmi4DCaIbrV1ac/+qhQ0d53rSOlgpLnRGEStlp17t15NWDZOMdww
 kON7Yr36aoynD/LqJUaMDljEa0Ceha2t8yYWDjjox0PRR8L9KWlR7K9YtitL5MJ5Zq
 lXu52lMAIyT0g==
Message-ID: <sashiko-outbox-262869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4] iavf: restore queues after failed VF reset
To: "Alexander Lopintsev" <cldlss@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <179689058943.98344.10263372273141815599.iavf-v4@gmail.com>
References: <179689058943.98344.10263372273141815599.iavf-v4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:16:53 +0000
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] iavf: missing VLAN and FDIR filter recovery in
  iavf_finish_config()
- [Medium] iavf: iavf_finish_config() retries every 2s under rtnl_lock()
  without backoff
- [Low] iavf: dev_addr check in iavf_add_ether_addrs() can drop
  non-set_mac retries
--

commit 179ea95bdfefdd6203d4e3a872f3b1bcf39a5b2d
Author: Alexander Lopintsev <cldlss@gmail.com>

iavf: restore queues after failed VF reset

This patch shares queue startup between iavf_open() and iavf_finish_config()
so a VF that keeps IFF_UP after a failed reset automatically restarts its
queues, reconciles MAC filters, and retries on failure.

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/et=
hernet/intel/iavf/iavf_main.c
> index 4de3ea8525b3f..260569ac7809b 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_main.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_main.c

[ ... ]

> @@ -2003,21 +2088,23 @@ static int iavf_reinit_interrupt_scheme(struct ia=
vf_adapter *adapter, bool runni
>  static void iavf_finish_config(struct work_struct *work)
>  {
>  	struct iavf_adapter *adapter;
> +	struct net_device *netdev;
>  	bool netdev_released =3D false;
>  	int pairs, err;
> =20
>  	adapter =3D container_of(work, struct iavf_adapter, finish_config);
> +	netdev =3D adapter->netdev;
> =20
>  	/* Always take RTNL first to prevent circular lock dependency;
>  	 * the dev->lock (=3D=3D netdev lock) is needed to update the queue num=
ber.
>  	 */
>  	rtnl_lock();
> -	netdev_lock(adapter->netdev);
> +	netdev_lock(netdev);

[ ... ]

> +		} else if ((netdev->flags & IFF_UP) &&
> +			   netif_device_present(netdev) &&
> +			   iavf_queue_recovery_ready(adapter) &&
> +			   (adapter->current_op =3D=3D VIRTCHNL_OP_UNKNOWN ||
> +			    adapter->current_op =3D=3D VIRTCHNL_OP_GET_STATS) &&
> +			   !(adapter->aq_required & (IAVF_FLAG_AQ_GET_CONFIG |
> +					    IAVF_FLAG_AQ_EXTENDED_CAPS)) &&
> +			   !(adapter->flags & (IAVF_FLAG_PF_COMMS_FAILED |
> +					       IAVF_FLAG_RESET_PENDING |
> +					       IAVF_FLAG_RESET_NEEDED)) &&
> +			   !test_bit(__IAVF_IN_REMOVE_TASK,
> +				     &adapter->crit_section)) {
> +			/* The netdev kept IFF_UP while the VF was down. */
> +			adapter->flags |=3D IAVF_FLAG_QUEUES_DISABLED;
> +			err =3D iavf_start_queues(adapter, true);
> +			adapter->queue_recovery_failed =3D !!err;
> +			if (err) {
> +				adapter->queue_recovery_retry =3D
> +					jiffies + msecs_to_jiffies(2000);
> +				if (net_ratelimit())
> +					netdev_err(netdev, "Failed to restart queues after VF reinitializat=
ion: %d\n",
> +						   err);
> +			}
>  		}

[Severity: Medium]
Can a persistent iavf_start_queues() failure stall rtnl_lock() and flood the
kernel log indefinitely?

When allocation or request_irq() fails persistently (for example under
sustained memory pressure), queue_recovery_retry resets to a fixed 2 seconds
with no backoff, so iavf_watchdog_step() keeps re-queuing finish_config.
Each retry holds global rtnl_lock() across GFP_KERNEL descriptor and
page-pool allocations, teardown, and iavf_irq_disable()'s per-vector
synchronize_irq(), stalling system-wide networking operations.

In addition, net_ratelimit() allows 10 messages per 5 seconds, so the 0.5 Hz
netdev_err() never gets suppressed, and inner failure paths
(iavf_setup_all_tx_resources(), iavf_setup_all_rx_resources(),
iavf_request_traffic_irqs()) emit unratelimited logs on every retry.

Using exponential backoff for queue_recovery_retry and rate-limiting the
repeated failure diagnostics would avoid sustained rtnl_lock() contention
and unbounded log flooding.

[ ... ]

> @@ -4472,37 +4599,17 @@ static void iavf_restore_fdir_filters(struct iavf=
_adapter *adapter)
>  	spin_unlock_bh(&adapter->fdir_fltr_lock);
>  }
> =20
> -/**
> - * iavf_open - Called when a network interface is made active
> - * @netdev: network interface device structure
> - *
> - * Returns 0 on success, negative value on failure
> - *
> - * The open entry point is called when a network interface is made
> - * active by the system (IFF_UP).  At this point all resources needed
> - * for transmit and receive operations are allocated, the interrupt
> - * handler is registered with the OS, the watchdog is started,
> - * and the stack is notified that the interface is ready.
> - **/
> -static int iavf_open(struct net_device *netdev)
> +static int iavf_start_queues(struct iavf_adapter *adapter, bool reinit)
>  {
> -	struct iavf_adapter *adapter =3D netdev_priv(netdev);
> +	struct net_device *netdev =3D adapter->netdev;
>  	int err;
> =20
>  	netdev_assert_locked(netdev);
> =20
> -	if (adapter->flags & IAVF_FLAG_PF_COMMS_FAILED) {
> -		dev_err(&adapter->pdev->dev, "Unable to open device due to PF driver f=
ailure.\n");
> -		return -EIO;
> -	}
> -
> -	if (adapter->state !=3D __IAVF_DOWN)
> -		return -EBUSY;
> -
> -	if (adapter->state =3D=3D __IAVF_RUNNING &&
> -	    !test_bit(__IAVF_VSI_DOWN, adapter->vsi.state)) {
> -		dev_dbg(&adapter->pdev->dev, "VF is already open.\n");
> -		return 0;
> +	if (reinit) {
> +		err =3D iavf_reinit_mac_filters(adapter);
> +		if (err)
> +			return err;
>  	}

[Severity: Medium]
Does this recovery path silently drop configured non-zero VLAN filters,
active Flow Director rules, and promiscuous/allmulti state?

When a failed VF reset enters iavf_disable_vf(), it frees all entries in
adapter->vlan_filter_list and zeroes adapter->num_vlan_filters.  Because
IFF_UP is preserved across recovery, 802.1Q does not re-invoke
ndo_vlan_rx_add_vid(), so VLAN traffic is dropped once the VF returns to
__IAVF_RUNNING.

iavf_disable_vf() also leaves Flow Director entries in IAVF_FDIR_FLTR_ACTIV=
E,
which iavf_restore_fdir_filters() skips (it only replays DIS_PENDING and
INACTIVE entries), and leaves current_netdev_promisc_flags untouched so
iavf_configure() -> iavf_set_rx_mode() skips reprogramming promiscuous and
allmulti mode on the PF.

> diff --git a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c b/drivers/ne=
t/ethernet/intel/iavf/iavf_virtchnl.c
> index e6b7e8f82c7c1..53c73da31aa2b 100644
> --- a/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c
> +++ b/drivers/net/ethernet/intel/iavf/iavf_virtchnl.c

[ ... ]

> @@ -621,12 +621,34 @@ int iavf_add_ether_addrs(struct iavf_adapter *adapt=
er)
>  	spin_unlock_bh(&adapter->mac_vlan_list_lock);
> =20
>  	ret =3D iavf_send_pf_msg(adapter, VIRTCHNL_OP_ADD_ETH_ADDR, (u8 *)veal,=
 len);
> -	kfree(veal);
>  	if (ret) {
> -		dev_err(&adapter->pdev->dev,
> -			"Unable to send ADD_ETH_ADDR message to PF, error %d\n", ret);
> +		/* Preserve the unsent batch for recovery retries. */
> +		spin_lock_bh(&adapter->mac_vlan_list_lock);
> +		list_for_each_entry(f, &adapter->mac_filter_list, list) {
> +			if (f->remove)
> +				continue;
> +			/* ndo_set_mac rolls back failed primary changes. */
> +			if (f->is_primary &&
> +			    !ether_addr_equal(f->macaddr,
> +					      adapter->netdev->dev_addr))
> +				continue;
> +			for (i =3D 0; i < count; i++) {
> +				if (ether_addr_equal(f->macaddr,
> +						     veal->list[i].addr)) {
> +					f->add =3D true;
> +					adapter->aq_required |=3D
> +						IAVF_FLAG_AQ_ADD_MAC_FILTER;
> +					break;
> +				}
> +			}
> +		}
> +		spin_unlock_bh(&adapter->mac_vlan_list_lock);
> +		dev_err_ratelimited(&adapter->pdev->dev,
> +				    "Unable to send ADD_ETH_ADDR message to PF, error %d\n",
> +				    ret);
>  		adapter->current_op =3D VIRTCHNL_OP_UNKNOWN;
>  	}
> +	kfree(veal);

[Severity: Low]
Can this netdev->dev_addr check skip restoring a primary MAC filter when
ndo_set_mac is not running?

During a reset where the PF changes the VF MAC under VLAN_V2_ALLOWED(),
VIRTCHNL_OP_GET_VF_RESOURCES updates adapter->hw.mac.addr while leaving
netdev->dev_addr unchanged until VIRTCHNL_OP_GET_OFFLOAD_VLAN_V2_CAPS
completes.  If iavf_send_vf_offload_vlan_v2_msg() fails locally, a
subsequent iavf_close() -> iavf_down() clears current_op without syncing
netdev->dev_addr, and iavf_open() -> iavf_start_queues() queues a primary
filter for adapter->hw.mac.addr; a local send failure in the watchdog's
iavf_add_ether_addrs() then skips restoring f->add and
IAVF_FLAG_AQ_ADD_MAC_FILTER, leaving the filter unsent until another reset
or reopen.

The same mismatch occurs after a rejected iavf_set_mac() targeting an
existing unicast filter, because iavf_mac_add_reject() leaves f->is_primary
set on the retained entry.

Passing rollback responsibility explicitly from the caller
(iavf_set_mac_sync() vs iavf_process_aq_command()) would avoid inferring it
from netdev->dev_addr.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179689058943.98344.=
10263372273141815599.iavf-v4@gmail.com?part=3D1
