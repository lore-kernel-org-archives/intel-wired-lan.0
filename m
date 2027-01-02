Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F13606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 03:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=zo0QBgsx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWs3E8c3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1908D406ED;
	Sat,  2 Jan 2027 03:26:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eZRseqsrOGst; Sat,  2 Jan 2027 03:26:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 35CDC406F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798860374;
	b=mbdeAopSsBiz5po5EHt2VnCYRsLDCf+6ZoqTMf05xgMyKRUDaIFf78Y03KQCP91Ovr/8
	 4U4KPsqrrFsS+AIsI/Ijfwo9VHAUpMkTA0Gb4khBSY/hPIj42MUuUxew85KOsrzeirftk
	 ZTxJkNphwa0zSBWcZo6GAjMI8tWpP7YRPsVZfIB9uYqNKAkcPgiknBflCUR+HwoWReIu8
	 ThgftoCacX2s309+n/3F9wdd39TzND/mvjb6T/chS+yTQR06ETEvzGDmtFmZ7mmteeplR
	 UJMsiBbZ5wPuKG+nCos3AMfGaxcllBypyewX5siHn02Km72RiuBaQULjEz/QcseyGpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798860374;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=3JQkrRNbS9BS85iH2fNQGb8ZQxa/GpbPDR1Zy0aSTOU=;
	b=lJv7FWYBPZfWSgj6qjxLNUY046ieNPOPXbmf42DDHOXnvqoi382Cl65q58OP4tyrdcbw
	 akekfqNIeTHx3PKgaGuwRNfm/d57PTKYJVFZmPMKnMCCFGUw+G7Ow4XvxiW97IvXY1cdc
	 2yoBOYAfSTkxFE98kUb1Mz6oQuooMJCR+TuaX0fJbthyZCW2Aoif46BJK6ABjHWWLkHyr
	 l1/ILn32ZqgilrXnlpwCb0Ok6FqEMS/zJusVBz/obSX2gXokCfXWCntzeEUAYHDfD4hxQ
	 GES2URtGYJ887I9i8+2qQ7FsyS4p/8gzCJA9NvtfSGj/8fA7so53liSHODq1V81/ybA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWs3E8c3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798860374;
	bh=3JQkrRNbS9BS85iH2fNQGb8ZQxa/GpbPDR1Zy0aSTOU=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=zo0QBgsxX0aZZ8n34dWguQCxeFbrFMfMXrZioGiH0Js7a+pTdoGpDPAcz/PlN175Y
	 NPg9YmSO8Rbv6llGxbmWbBioZbH8mNXxBxEL4AJ2zkTllhn5EAr5Ci5r1sIZ1ANq90
	 5vpcjlHQIrK32efiyrhH/NmHZkdbRvPviLPGCnkeNe7TIGJ9Qv443YaqvMWAYhs/vR
	 HQcB96slYe9GfU8LhmJkYOB3n+jYo6pTcBVVgHSqhFwt/xyfkPbmkLnEtkBSytOWRb
	 vYzwZiIM3E8wN17D0q6m7FX6AEFrI/tmXQB7cu3q+Uk8nw+WpLk2hgylNODlXbC6PG
	 aok8BYpnXdfJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 35CDC406F2;
	Sat,  2 Jan 2027 03:26:14 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E1AD02DC
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 03:26:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C7D96406ED
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 03:26:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 90Jgj22sEKJQ for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 03:26:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BA93C406F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ZWs3E8c3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BA93C406F2
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 03:26:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 18304601EB;
 Sat,  2 Jan 2027 03:26:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0DE71F000C4;
 Sat,  2 Jan 2027 03:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798860368;
 bh=3JQkrRNbS9BS85iH2fNQGb8ZQxa/GpbPDR1Zy0aSTOU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZWs3E8c3pXS7sp0EHu7MousG4qFg5oVhKuh5bQeK+q7Qj5TzovnBykD4E50V78M+F
 USdqxbL6Xhu3ytt8ivsdN1jil+2Gk7q8/V9rNhjiJh/3f3MRj0RhJU4MTdhX+DUKtK
 OfdlcRM2lc8t6uJUam6LFlCEiXSWGk+fxTTLMRPz5O8UtpSGObgB8sa2BfMW3lPj6I
 b/4ZYRGigbHroAwD57V9/D6XADLB4y/aXX4yEOMuOUZr+go4lIgP6hslwwz3m9eCZD
 X6N3LhzNlvBd66L2PYpoh2C+eCr2RI5VEYXg//87mPzJn2x7wzczs0LVw/562xyU2j
 3AyTusf5x/B7g==
Message-ID: <sashiko-outbox-295150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 1/4] net: store RX hardware cycle timestamps in
 skb_shared_info
To: "Jason Xing" <kerneljasonxing@gmail.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20270101032431.31469-2-kerneljasonxing@gmail.com>
References: <20270101032431.31469-1-kerneljasonxing@gmail.com>
 <20270101032431.31469-2-kerneljasonxing@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] net: sock_recv_timestamp() drops RX cycle timestamps when
  hwtstamp is zero
- [Low] net: napi_reuse_skb() leaves SKBTX_HW_TSTAMP_NETDEV and hwcycles
  stale
--

commit 68a1ea553b53c354021a53bcfbaf048a2b39fb0a
Author: Jason Xing <kerneljasonxing@gmail.com>

net: store RX hardware cycle timestamps in skb_shared_info

This commit stores RX free-running hardware cycle timestamps in
skb_shared_info->hwcycles (unioned with tskey) and updates get_timestamp()
to read them via skb_hwtstamp_cycles() instead of netdev_get_tstamp().

> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index 4ad79de78f03b..93c3759afdb57 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
[ ... ]
> @@ -1819,6 +1822,15 @@ static inline struct skb_shared_hwtstamps *skb_hwt=
stamps(struct sk_buff *skb)
>  	return &skb_shinfo(skb)->hwtstamps;
>  }
> =20
> +static inline void skb_hwtstamp_cycles_set(struct sk_buff *skb,
> +					   ktime_t hwcycles)
> +{
> +	struct skb_shared_info *shinfo =3D skb_shinfo(skb);
> +
> +	shinfo->hwcycles =3D (u32)ktime_to_ns(hwcycles);
> +	shinfo->tx_flags |=3D SKBTX_HW_TSTAMP_NETDEV;
> +}

[Severity: Low]
Does napi_reuse_skb() leave SKBTX_HW_TSTAMP_NETDEV and shinfo->hwcycles
stale on recycled GRO skbs?

In net/core/gro.c, napi_reuse_skb() clears shinfo->hwtstamps.hwtstamp but
leaves shinfo->tx_flags and shinfo->hwcycles untouched.  A recycled skb
reused by a napi_gro_frags() driver for an untimestamped packet then still
has SKBTX_HW_TSTAMP_NETDEV set, fabricating a stale cycle timestamp.

[ ... ]

> diff --git a/net/socket.c b/net/socket.c
> index 2f2c89abd23df..7c4856c1b029d 100644
> --- a/net/socket.c
> +++ b/net/socket.c
> @@ -888,6 +888,17 @@ static bool skb_is_swtx_tstamp(const struct sk_buff =
*skb, int false_tstamp)
>  	return skb->tstamp && !false_tstamp && skb_is_err_queue(skb);
>  }
> =20
> +static ktime_t skb_hwtstamp_cycles(const struct sk_buff *skb, bool cycle=
s)
> +{
> +	const struct skb_shared_info *shinfo =3D skb_shinfo(skb);
> +
> +	/* ptp_vclock_cc masks cycles to 32 bits; BIT_ULL(32) keeps 0 valid. */
> +	if (cycles && (shinfo->tx_flags & SKBTX_HW_TSTAMP_NETDEV))
> +		return ns_to_ktime(BIT_ULL(32) | shinfo->hwcycles);
> +
> +	return shinfo->hwtstamps.hwtstamp;
> +}

[Severity: Low]
Can sock_recv_timestamp() drop valid RX cycle timestamps when
hwtstamps->hwtstamp is 0?

Previously, netdev_data shared a union with hwtstamps->hwtstamp, so
SKBTX_HW_TSTAMP_NETDEV implied a non-zero hwtstamps->hwtstamp.  Now that
hwcycles is stored separately, sock_recv_timestamp() still gates
__sock_recv_timestamp() on hwtstamps->hwtstamp alone:

include/net/sock.h:sock_recv_timestamp() {
	...
	if (sock_flag(sk, SOCK_RCVTSTAMP) ||
	    (tsflags & SOF_TIMESTAMPING_RX_SOFTWARE) ||
	    (kt && tsflags & SOF_TIMESTAMPING_SOFTWARE) ||
	    (hwtstamps->hwtstamp &&
	     (tsflags & SOF_TIMESTAMPING_RAW_HARDWARE)))
		__sock_recv_timestamp(msg, sk, skb);
	...
}

When a socket enables SOF_TIMESTAMPING_BIND_PHC with
SOF_TIMESTAMPING_RAW_HARDWARE and no software timestamping, a packet whose
adjustable PHC timestamp is 0 skips __sock_recv_timestamp() and silently
drops its vclock timestamp even though SKBTX_HW_TSTAMP_NETDEV is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101032431.3146=
9-1-kerneljasonxing@gmail.com?part=3D1
