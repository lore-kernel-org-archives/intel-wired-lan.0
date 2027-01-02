Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504E3606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 03:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=UBgjtlYz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbWdcUPD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2496C605E4;
	Sat,  2 Jan 2027 03:26:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hfitgWd7SO0c; Sat,  2 Jan 2027 03:26:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 528C6606A7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798860372;
	b=m/6t6KCmFPpYIp7NvUu5J2Juy+ZQPItxTaumSuetHhHWKX/V4MqUb9P/SqGV0COY0aBw
	 v28bjFneqatpEEKaQXFd5c1rGzA+lKnXGc31rSOFovkWxizuAdg9V968KyMyszbDUFakR
	 aa9A3G2etBDxlxV158egWKyfjHGi8AQVjg4fiYRFaVSNYdbaAXDQv0KeF1iaEi/FYK8S7
	 5o+LwigqGgOaOIP10b+O/LbIK4+DP/Duuw6Q9s2Mg7PU0K13PRU3c9ZNx95/Amd1WQlHp
	 hwOgOYmz1YUXTnZw37exSbdy50+L7uOwhy5D5mPsS6bpD4ugpXIdCZL4HjvPlYCue8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798860372;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=H2LQp6HuztYBCAaS3G6ACtyc97xp7g35Ew68BlYYec4=;
	b=C6VRVgBp/xTFP+NGT5HEgVQLEL3ay8KrK2IHeYvXpTsfRcBG8og1NNrsNGszvGJZu7fO
	 ZWBz5yW4h4mBd5Ip534+XRZ77DQQFE08IJS/0jW2mWrbCyDYn57BuVCL5s8FzE/b2WPpE
	 mkTzuRNwkbTGEzGc6pP0miMPtITHVLiay9WkjWEQEUJMM0Qek907xypZ0EOw7k8rASUDX
	 DtliX5M/sV2EFw8e6i2VA1ixSvN25xBFluaJHk8K/9V748ctOagRX2j90grkt2911ls33
	 cHC2YZQo+J9saWpLfGEGj8srrwcg0TcJ+kiOFFDigIWI1jw8ni3hZsMGaxmrTRuYQHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798860372;
	bh=H2LQp6HuztYBCAaS3G6ACtyc97xp7g35Ew68BlYYec4=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=UBgjtlYzVFjeuQK4w4Ctmij7WnyR+21hBDlB0qBP4qciNl7XChmQ1oKmOPnqsKt6m
	 pzBHASnkd11gVywglkCauifpkxAms1JkifR+59dvuHSM8hyo366EJ3rSReHWF7mvei
	 ucSCCdM15RB/eXEn3j/oZYeTyUYeUrrqisbC5OhKvkauG3zAJhh9kMbFgw+EP8p/E8
	 ts0GsGKzapbnmU65n9ttOW1KmR35aL5k1AUkKZozhgTvxF1JZVW/pJHbRuogUQ7lYK
	 54Dj1Qnha7VoojQxmIMrxaL7saiHRg03BN9xEEHx+DQEht8szU4RjAfI/9klFqlYe/
	 NeF+38+8YZKUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 528C6606A7;
	Sat,  2 Jan 2027 03:26:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AD2C12DC
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 03:26:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 931FE400BD
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 03:26:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NYY2tkFX3jmo for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 03:26:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9A64240071
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=WbWdcUPD
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9A64240071
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 03:26:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7244D41FC9;
 Sat,  2 Jan 2027 03:26:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40DD31F000C4;
 Sat,  2 Jan 2027 03:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798860369;
 bh=H2LQp6HuztYBCAaS3G6ACtyc97xp7g35Ew68BlYYec4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WbWdcUPDMTYWLCSLQ8bwFFsb7JPS12q1R7CVlbZi+upVnLE52X6JBdv5dB+KwmBqK
 Dhfvevs76Ps54kBBhL9BiAq1YywWg3TctLKJE0Bs/g4OkKNDygX18Il3op5cxxQE8c
 UYd3qdMQ+1n5tWJSKYh0NhfeO9Lvdt7poom5fZ++N6mLp87ZymdsOQHPqjt+wLpDwA
 582rA3fpFWRwQOUboQ+Ajd7WIjAE60jMhyBA9pRDo1cJqyscMShalWYqBjtJPWdoCI
 ZkCCzWzv5IjUR9iehYLMQN+G92QhuKYjtNMJjEARhSLjZPdL6maHvzzUJF9p/wUk2y
 zKg9tgZA8I8Aw==
Message-ID: <sashiko-outbox-295152@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 3/4] igc: convert RX hardware timestamps in NAPI to
 fix UAF and pointer leaks
To: "Jason Xing" <kerneljasonxing@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20270101032431.31469-4-kerneljasonxing@gmail.com>
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
 <20270101032431.31469-4-kerneljasonxing@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 03:26:08 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] igc: data race on adapter->link_speed in igc_ptp_rx_hwtstamp()
--

commit 0432ae97b344cdcba75f38973e7585ff95621835
Author: Jason Xing <kerneljasonxing@gmail.com>

igc: convert RX hardware timestamps in NAPI to fix UAF and pointer leaks

This commit converts inline RX hardware timestamps (timer0 and timer1)
directly in NAPI via igc_ptp_rx_hwtstamp() instead of storing the raw
ctx->rx_ts pointer in skb_hwtstamps(skb)->netdev_data, and removes the
ndo_get_tstamp callback.

> diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethe=
rnet/intel/igc/igc_main.c
> index a3b153bbb081c..beed42ee0bd5b 100644
> --- a/drivers/net/ethernet/intel/igc/igc_main.c
> +++ b/drivers/net/ethernet/intel/igc/igc_main.c
> @@ -1962,6 +1962,19 @@ static void igc_add_rx_frag(struct igc_ring *rx_ri=
ng,
>  	igc_rx_buffer_flip(rx_buffer, truesize);
>  }
> =20
> +static void igc_ptp_rx_hwtstamp(struct igc_adapter *adapter,
> +				struct igc_inline_rx_tstamps *rx_ts,
> +				struct sk_buff *skb)
> +{
> +	if (!rx_ts)
> +		return;
> +
> +	skb_hwtstamps(skb)->hwtstamp =3D
> +		igc_ptp_rx_pktstamp(adapter, rx_ts->timer0);
> +	skb_hwtstamp_cycles_set(skb,
> +				igc_ptp_rx_pktstamp(adapter, rx_ts->timer1));
> +}

[Severity: Low]
Can these two igc_ptp_rx_pktstamp() calls race with igc_watchdog_task() on
adapter->link_speed?

igc_ptp_rx_pktstamp() performs a plain unlocked read of adapter->link_speed
to pick the RX latency adjustment.  Concurrently, igc_watchdog_task() updat=
es
adapter->link_speed without locks (via hw->mac.ops.get_speed_and_duplex() on
link up, or setting it to 0 on link down):

CPU0 (NAPI)                       CPU1 (kworker)
igc_ptp_rx_hwtstamp()
  igc_ptp_rx_pktstamp(..., timer0)
    switch (adapter->link_speed)
                                  igc_watchdog_task()
                                    adapter->link_speed =3D 0;  <-- data ra=
ce
  igc_ptp_rx_pktstamp(..., timer1)
    switch (adapter->link_speed)  <-- different latency adjustment

Besides triggering KCSAN, a link-state transition between the two calls can
apply different RX latency offsets to hwtstamp and hwcycles for the same
packet (diverging by up to 6450 ns).

Snapshotting adapter->link_speed once with READ_ONCE() before converting
timer0 and timer1 (paired with WRITE_ONCE() on the writer side) would keep
both timestamps consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101032431.3146=
9-1-kerneljasonxing@gmail.com?part=3D3
