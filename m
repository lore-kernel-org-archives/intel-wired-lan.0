Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A262606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 08:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=M59dh2DR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GERR4Z/8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 01B8140515;
	Tue, 15 Dec 2026 08:35:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YF79SgArTTLN; Tue, 15 Dec 2026 08:35:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3B53040521
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797323702;
	b=s0DQNxRVe+8RZbSvu8Jo+69TKeOd72tj4C9UZmhfLk7XXpK4OgBDXO+2hZDz4HNBLN8s
	 KU6md8fz+EM3TwSthCvm4GmNqiH+efK6imT79GxkLh8df/U+rcCmiie3Ip9C7dvV3AjaV
	 qo6N08KXSyq2Qfkpy058LFnDFJe6Qp1mvA7zmWb4pdzGq03So8YW6cMpXmAZuw5SUJu6O
	 YAcWKXTh5MmuT9gCRTdsim9vZNTn6Dfl+03vpmYudk9KQWS5eU4IunFTMK4aBMUxFr608
	 AN2eEipM552oOvlphaSLHC0xLekdV+tOPOoJ8LIQguXCCJTkcDc5Mr71D6zf3Q/JzFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797323702;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=V6CpFwmk1qKmkf/taHsS/Oa8+5+2mR83vi3WYdt+DPE=;
	b=narJS7cUuLg46trC6X7A0TTL4r/m1tLAI0c0jyM7OFErGbw+UlbGGnMUskQgw+vPzFol
	 CJ4i8txwp6WZJEXCFEhxNpUW7brW/ROS2WF9A6+3VSKVO83p2q1VoOFJ9BciJeVkQdsdG
	 kWnYlT6PJv1lKMC6r2fDWsk7dxhhbeGhkb1YY9vUMIf4NjWxBYYkJpZveh9YMcMKrggS8
	 xjr3aar0dft5yN4jlkB8nIHEOCB06Wbyqth/GZifyuoL8G5IpCRxcdR37i+qIs1KDZXFL
	 ppBL40afmWNw2WsH7cZ5H5Wh9qScXsR+4sY1K9Cifh53aLNNW9MNmxOemKaJ0p6OrnQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GERR4Z/8";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797323702;
	bh=V6CpFwmk1qKmkf/taHsS/Oa8+5+2mR83vi3WYdt+DPE=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=M59dh2DRBl0uLv18McG7XF6vHOIaaxlkOPynus7Li7Bs6jPGeOrivQtyXgVTKBwx0
	 U9if+KWcSkK9D6TcYa/f/XadDhXRr3k5lbwea2BkciUSf6HVvgUPYGTqvF8VHxmPnl
	 McAsm8WPFjVvkiK7L767lC1A233WyvJ/19m06P40+Rp6w7vLWD9FkDi8GqH+/8OQRo
	 INtvlLhoNu8s2AOuEdcDO10ZA+BDY3mVJfkA6Gs5Q3y1Vrkks6aCse5A/vlZsbmD01
	 ZinaWlUXO3WYFnEm9hSCc6OtyLWb6ACCbQyNRk70XigH4SQeQZatCyUUDiTKgJ0D/+
	 ukWjk/TtJojqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3B53040521;
	Tue, 15 Dec 2026 08:35:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1A2FC25C
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 08:35:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0BBF040521
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 08:35:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m0y9oSbOl6F2 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 15 Dec 2026 08:35:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 060EE40515
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=GERR4Z/8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 060EE40515
 for <intel-wired-lan@lists.osuosl.org>; Tue, 15 Dec 2026 08:34:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3BF0D43EF3;
 Tue, 15 Dec 2026 08:34:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A4971F00936;
 Tue, 15 Dec 2026 08:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797323698;
 bh=V6CpFwmk1qKmkf/taHsS/Oa8+5+2mR83vi3WYdt+DPE=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GERR4Z/8sumjkSsKJ2v8V7AoeFIy9W26obZ28mKpEM7TuJ8Ce/Fj2PIIr2ZlPYrEL
 7AtrQDc9lou6YeBBLDQXPa2AwQKhsVpPsbpxdzHP9iYL/nE022RHYIUXDggRcu3eym
 WbstnCN1KaW6oeb/J6mXzZ+3N9zSgVz+E12hxx0EY5D96Lv7YSvwld8OLxXjDGtHYB
 QGfvkpYxtSwZbD2oLhNGyRVnsFVgliWhOZGrFmJmB9lqliD9SVfGfeshTVgaBJLfl3
 EnNbT2YTQTwZOwvCQzx21EQZXzZOGu4QvhVL/xBPwiYl8sNNx8K4tWN3ZzW6/E0ql4
 MfhvsOhlvPfUA==
Message-ID: <sashiko-outbox-270219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] ixgbe: ptp: init timecounter before registering the
 clock
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261214082939.2497544-1-yuanfuxie@stu.pku.edu.cn>
References: <20261214082939.2497544-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 08:34:57 +0000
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ixgbe: ixgbe_ptp_create_clock() resets hardware before clearing
  tstamp_config
- [Medium] ixgbe: missing PTP hardware rollback on ptp_clock_register()
  failure
--

commit 87b88f145848ff52f568ff00bec9cc257c52cfb7
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

ixgbe: ptp: init timecounter before registering the clock

This commit moves ixgbe_ptp_reset() from ixgbe_ptp_init() into
ixgbe_ptp_create_clock() before ptp_clock_register(), and initializes
ptp_tx_work earlier, so the cyclecounter and timecounter are initialized
before the PHC device is exposed.

> diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c b/drivers/net/e=
thernet/intel/ixgbe/ixgbe_ptp.c
> index 6885d2343c483..43f2ced4031d0 100644
> --- a/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c
> +++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c

[ ... ]

> @@ -1436,6 +1438,8 @@ static long ixgbe_ptp_create_clock(struct ixgbe_ada=
pter *adapter)
>  		return -EOPNOTSUPP;
>  	}
> =20
> +	ixgbe_ptp_reset(adapter);

[Severity: High]
Does calling ixgbe_ptp_reset() here leave hardware timestamping enabled
while adapter->tstamp_config is later reset to disabled?

ixgbe_ptp_stop() clears adapter->ptp_clock without clearing
adapter->tstamp_config.  If timestamping was enabled before ixgbe_close(),
the next ixgbe_open() programs the timesync registers and sets
IXGBE_FLAG_RX_HWTSTAMP_ENABLED from that stale config.

ixgbe_ptp_create_clock() then resets adapter->tstamp_config to
HWTSTAMP_FILTER_NONE and HWTSTAMP_TX_OFF without updating the hardware or
adapter->flags.  On X550 and E610, every received packet across all RSS
queues then hits ixgbe_ptp_rx_hwtstamp() and serializes on tmreg_lock.

Resetting adapter->tstamp_config before calling ixgbe_ptp_reset() would
keep hardware and software state in sync.

> =20
>  	adapter->ptp_clock =3D ptp_clock_register(&adapter->ptp_caps,
>  						&adapter->pdev->dev);
>  	if (IS_ERR(adapter->ptp_clock)) {

[Severity: Medium]
Should this error path roll back the PTP hardware state enabled by
ixgbe_ptp_reset()?

When ptp_clock_register() fails, ixgbe_ptp_init() returns without setting
__IXGBE_PTP_RUNNING, but ixgbe_open() still brings the interface up.  On
X550 and E610, ixgbe_ptp_init_systime() has already activated SYSTIME and
unmasked IXGBE_EIMS_TIMESYNC, and any active Rx timestamp flags stay set.

Because __IXGBE_PTP_RUNNING is clear, ixgbe_service_task() skips overflow
and hang checks and ixgbe_ptp_suspend() returns early without cleaning up
that state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082939.2497=
544-1-yuanfuxie@stu.pku.edu.cn?part=3D1
