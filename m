Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED38606A327
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 15:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=A3/zO3SX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxTlFJfc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 92B2740BA2;
	Fri, 11 Dec 2026 15:35:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YVa01o5SV_YW; Fri, 11 Dec 2026 15:35:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A5C6440BA7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797003319;
	b=oKFQ1FNu3JIIpxQ6ZcoZ3T4CDy56ByqnznoIJybFE0fUh5PwE5FdxSkeqlGqo1VCHZa7
	 yu3vVCdHTgBMT7WNwjqENj9kQNuJUa4jaFwRdMPBirKe8FNmjFKNvyn2eeUU6zhpAkXWx
	 0h0AiC0Im8Hz07dg1NfAbyJrM4rGmlej9/mf8nDWwestdmYCdRIhytc9c5x6+Kg3KJUkF
	 O/cr+pLjG6WfLbhBk9k6RLokfIm3pYx3p4Gp25yuTfxbS0gU6K2344kIpfapvfIiDjVTE
	 uaZOf474qh+tRYLQThqg6WpK/GhAWTd21tnIjxveqThwelISFe4gff8gg9tbY/CBIpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003319;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=fs/Lm5Dz14S0Wp6HP1aPPcKpUwyXpeaQPu3193Z2Qhw=;
	b=oJarouUCUrvnqpK1YH5iPnndCOsB5Z0GXi5NI1TLbF664ksJs/+hOe+/r2B/0b0Ool5D
	 B7ESvv9kq2vqqX9q+9Les4AZq1ps1RnYZPeFm80dXQyOSg43fMrReg07vx5jBaXINsRwo
	 epIU5w9F0okwmTs2w/iCr0S7+AQ3b0/vhkpBxETSOrijUSdMMoRoxbH4YS5O3yNMJdGYr
	 rUMAekFlFaOiU2NaGd9qfhJTZ6MwJeZ0Kn+KkfSQlRoH3NHrqphZHEN1jMyaEYX1rhCrz
	 syJdf9stEF8ldB61bzGbGk4r/1WH+pbkrD3wcMn6oMyeT5f3bWsLeZ2GE+QzDUdsHqg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AxTlFJfc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797003319;
	bh=fs/Lm5Dz14S0Wp6HP1aPPcKpUwyXpeaQPu3193Z2Qhw=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=A3/zO3SXY/7Ry3nPihgFnncFrrVUKN4CECW7gq7oYuzywVJXn6Eucw6i4HR75J8cg
	 s/v031yiKqvLQ/leARrfX5OuEsBNQSBfAljl5jKXOshnuDA5cRGsLM35cWGHGOzIRo
	 nvgB135Tbvs0541hm8jtfp0H8kP2bomdyUVGPhUUC5El8oKn2kUHiF/7ShvC7qgHoY
	 zaywkLtkH/w173Z/mp5CizC6fULvj5muuh0Bb/9jnv0yXIxRW2uFudJbc7rJSNvr4Q
	 BSUGaEgLwjhRRc9KPyeMNPR9lY4zA//UeHYiRTauSfuUUBoY2thQR3AaN+JTf1ygxZ
	 oLhVbqRdjSbCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A5C6440BA7;
	Fri, 11 Dec 2026 15:35:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 62D1E762
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 54F1640B5D
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DILqNy02X8Qm for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5AED840B1B
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=AxTlFJfc
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5AED840B1B
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 038F04536C;
 Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD5B51F01565;
 Fri, 11 Dec 2026 15:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797003313;
 bh=fs/Lm5Dz14S0Wp6HP1aPPcKpUwyXpeaQPu3193Z2Qhw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AxTlFJfcN00tKjW3XlJZTvjX7KgnXMQWNvYB9XFQ0n83Ulls3ixYJGcvP3ab0bpVw
 aA8bPRIo+iEiDnSW8kE5LPt/9XGhDIbhXx2K8w7rw/GyStJac4ANKlVX+W8DsIiF0v
 iIvvJj2qiYy2mtMUEGCZy/gpZJ5m8sbxtAnwU7+CV+ZSxXtX7Rq+/RDX4/zFvMtl1E
 TYSaRP7MCKeaUwxu3uCtrszT3YhK9Mt8oZva8QkuQJORXeTFpfK/eo/3wzKYy7jOaf
 rhKiWlJU41+4n4h4mjd0uRhsHIv/JyBi+RTROj8xM7Bwmpr2m0iEpnqpDu1MJkHmH+
 e+Q7pquOGaCKg==
Message-ID: <sashiko-outbox-263836@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 5/6] igb: resume the device before changing XDP
 or XSK settings
To: "Antonio Quartulli" <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210153450.1913294-6-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-6-antonio@mandelbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 15:35:13 +0000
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
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] igb: unchecked pm_runtime_get_sync() in igb_xdp() races with
  runtime resume
--

commit 6775289fe60ea8433c638fbb2a6296dcf3491d36
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: resume the device before changing XDP or XSK settings

This commit resumes the device with pm_runtime_get_sync() for the duration
of igb_xdp(), and adds checks in igb_xdp_setup(), igb_change_mtu(), and
igb_xsk_pool_setup() to handle rings without resources after a failed
resume or while the interface is down.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 6800aea1a9beb..2907a78b97c9b 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
[ ... ]
> @@ -2943,16 +2967,30 @@ static int igb_xdp_setup(struct net_device *dev, =
struct netdev_bpf *bpf)
>  static int igb_xdp(struct net_device *dev, struct netdev_bpf *xdp)
>  {
>  	struct igb_adapter *adapter =3D netdev_priv(dev);
> +	int err;
> +
> +	/* The rings only exist while the device is resumed, and resuming
> +	 * rebuilds them without RTNL. If resuming fails, the device stays
> +	 * detached, with rings that have no resources: igb_xdp_setup() and
> +	 * igb_xsk_pool_setup() check for that.
> +	 */
> +	pm_runtime_get_sync(&adapter->pdev->dev);
> =20
>  	switch (xdp->command) {
>  	case XDP_SETUP_PROG:
> -		return igb_xdp_setup(dev, xdp);
> +		err =3D igb_xdp_setup(dev, xdp);
> +		break;
>  	case XDP_SETUP_XSK_POOL:
> -		return igb_xsk_pool_setup(adapter, xdp->xsk.pool,
> -					  xdp->xsk.queue_id);
> +		err =3D igb_xsk_pool_setup(adapter, xdp->xsk.pool,
> +					 xdp->xsk.queue_id);
> +		break;
>  	default:
> -		return -EINVAL;
> +		err =3D -EINVAL;
>  	}
> +
> +	pm_runtime_put(&adapter->pdev->dev);
> +
> +	return err;
>  }

[Severity: Medium]
Can ignoring the return value of pm_runtime_get_sync() still let
igb_xdp_setup() and igb_xsk_pool_setup() race with a concurrent
__igb_resume()?

On any resume callback error, rpm_resume() resets runtime_status back to
RPM_SUSPENDED without setting dev->power.runtime_error, and wakes waiters:

drivers/base/power/runtime.c:rpm_resume() {
    ...
	retval =3D rpm_callback(callback, dev);
	if (retval) {
		__update_runtime_status(dev, RPM_SUSPENDED);
		pm_runtime_cancel_pending(dev);
		dev_pm_enable_wake_irq_check(dev, false);
	}
    ...
}

Because the usage_count held by pm_runtime_get_sync() only blocks suspend
and not another resume, a non-RTNL caller such as writing "on" to sysfs
power/control (via pm_runtime_forbid()) can immediately re-enter
__igb_resume() while igb_xdp() proceeds under RTNL:

CPU0 (RTNL held)                  CPU1 (no RTNL)
igb_xdp()
  pm_runtime_get_sync() fails
    status -> RPM_SUSPENDED
                                  pm_runtime_forbid() -> __igb_resume()
                                    igb_init_interrupt_scheme()
                                      igb_set_interrupt_capability()
                                        num_rx_queues =3D rss_queues
  igb_xdp_setup()
    adapter->rx_ring[0]->desc  <-- NULL pointer dereference
                                      igb_alloc_q_vectors()
                                        adapter->rx_ring[i] =3D ...

The same race can dereference a NULL rx_ring in igb_xsk_pool_enable() and
igb_xsk_pool_disable(), or let igb_xsk_pool_disable() call
xsk_pool_dma_unmap() while a retrying __igb_resume() -> __igb_open()
configures the ring with that pool.

Checking the return value of pm_runtime_get_sync() to bail out on enable or
attach, and serializing failed-resume cleanup against __igb_resume() with a
driver-private lock ordered below RTNL and runtime PM, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210153450.1913=
294-1-antonio@mandelbit.com?part=3D5
