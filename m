Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F36606A327
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 15:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qI+FgkFu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENNK+EKi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 49C4140B6E;
	Fri, 11 Dec 2026 15:35:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rrzms-Vd1e6r; Fri, 11 Dec 2026 15:35:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 803EA40B6F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797003317;
	b=YSNh3Ou3xAD3LrMwN/YpLOiIbTXbHtykVNLe5H72kZ5A8AdZgdcGQM5n7LfZGZEkUSTV
	 p7r0P8a0CLeZ+bler3cLn4XRZ87nVWeRPojY4A4lserbUlFRK/zggs+a4foAchupv6OIQ
	 s2svVDvmUUYZjlSwunHtXp431ezz/EOxveyNtPKoG+jBmHVi9ZKdbG/f1BIFbajA3aLlr
	 8/9HXsKVOMTPDIEilMlYOyUAmSHpA+JptpLESXSICXGGm8ZvHkPXjbM5l0syhlr0N3oTD
	 kGAD5em5um3DUPy+W7t/QzcPL04fovOqyNaUXcm/AtJ09Xd7BaXN2b1qTjbyjRM6O8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003317;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=XuplvWOBCuIAO19IJJWXoAzMcOjueqVNcm5o9IYgn0s=;
	b=BQwifeKlmfFEE7KxsPCBq5UgIvDlKCkgRU6Cv24mCQ5OQZQqHG04M2r+kfSppXl0o7e3
	 zIE/oVf3IdBrvbc+CvzzXOc6uf/xveLEnusS0ZI8NXOQVUKTUmEQVzYlu33VwzRUXUsXV
	 oMr4fiI7VK1L7V4zDqkmbHri9OuH0UqcSyBmIU7Vcs/31/COC4sVD6RVq4E0fBKnuclhy
	 O6sJWIwExGyYX5Uxjtt+WVgGN6g3hf4+/ExSMHqu1kcMyEKLTFzQDdcHpV/xtSHHefN7I
	 lRyvpdRUfi8kqlkadzkK2QyZDYjnaONDSWGh4/6vtDA3yhKT3RD7aZZSL/gTlVPmF5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797003317;
	bh=XuplvWOBCuIAO19IJJWXoAzMcOjueqVNcm5o9IYgn0s=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=qI+FgkFuLY9bmrmCN6DBgoVZeQJxRl5l07IiM49YZnVyE76nTT1tfHs6eTWKbBR3y
	 nYUYSq0TdokkO4MJ20aogwO51WcXGx0krvs7ShwpJn7dCuE4KrqrHLZdn7PyAhEr0f
	 FgUvVghVRXRogyYcSC0PL4DHkB7pXuNg8O+Mais26wklK8xJQhJH0tb+zKtDLTmv/K
	 2y7cOXYJ0JmiS2UXXFuJyybd16C2kkA0CZREAwnwC7xiVr03Jtf24PL53EJ9AtMo30
	 1xZJ/BZD46Ql2HLMiARCcduI0lXZXVXZs+CyH8MIGqUoHUwuAJiV1Fujyq63QH+X/P
	 0hH7uQkppkupQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 803EA40B6F;
	Fri, 11 Dec 2026 15:35:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C50F5762
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B5E308112F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q9zNyWruWMt4 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 15:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BE53F81127
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=ENNK+EKi
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BE53F81127
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 15:35:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EBABC63712;
 Fri, 11 Dec 2026 15:35:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 846491F01563;
 Fri, 11 Dec 2026 15:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797003312;
 bh=XuplvWOBCuIAO19IJJWXoAzMcOjueqVNcm5o9IYgn0s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ENNK+EKiRyVPlUmte+fiL9h9eMTga6h+8JbiM6qLbtxkCPUpaMbyu7tUmJFQPrgi8
 Z+5lIhfU++Exep+rfPPIb4uSpD6b75chNn0McJpw/6yXSmGzWFHcbVZDmkrHYro41q
 O7h2ciEHS0Q/EnqYwzOlBL9cLgtjh0wbENdJG4lSHf8A7Mp1iRw5P654eDzjBZm5iD
 hZYwWd60v4LaIgkQOTUN6+KvfkpvFthJdc49v2lycj8Dec38g6jfNoLhCzWJbbZWUg
 RdpImYMHjxBuk9OigKMyp5M7BDENHJHoGyTVzu4EWejOaGuIpGPqHjedSKc5UD/j+l
 RW/wkTzIcjftw==
Message-ID: <sashiko-outbox-263834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v8 3/6] igb: fix RTNL assertions when resuming from
 runtime suspend
To: "Antonio Quartulli" <antonio@mandelbit.com>,
 intel-wired-lan@lists.osuosl.org
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210153450.1913294-4-antonio@mandelbit.com>
References: <20261210153450.1913294-1-antonio@mandelbit.com>
 <20261210153450.1913294-4-antonio@mandelbit.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 15:35:12 +0000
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
- [Medium] igb: runtime resume still triggers ASSERT_RTNL() in
  igb_write_rss_key()
--

commit 95e67c7d58d9d80377bd50bd0d7bbaa8eb7918fb
Author: Antonio Quartulli <antonio@mandelbit.com>

igb: fix RTNL assertions when resuming from runtime suspend

This commit defers netif_set_real_num_queues() and igb_set_queue_napi()
from __igb_open() to a work item when resuming from runtime suspend without
RTNL, and drops packets for queues beyond adapter->num_tx_queues until the
work item runs.

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 2fb9615d3bab3..739926cf4847d 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c

[ ... ]

> @@ -9652,8 +9696,11 @@ static int __igb_resume(struct device *dev, bool r=
pm)
> =20
>  	if (!rpm)
>  		rtnl_lock();
> -	if (!err && netif_running(netdev))
> -		err =3D __igb_open(netdev, true);
> +	if (!err && netif_running(netdev)) {
> +		err =3D __igb_open(netdev, true, !rpm);
> +		if (!err && rpm)
> +			schedule_work(&adapter->rtnl_resume_task);
> +	}
> =20
>  	if (!err)
>  		netif_device_attach(netdev);

[Severity: Medium]
Does this path still trigger ASSERT_RTNL() in igb_write_rss_key() during
an asynchronous runtime resume?

When __igb_resume() runs with rpm set, __igb_open() still unconditionally
calls igb_configure() -> igb_setup_mrqc() -> igb_write_rss_key() without
RTNL held.  Because igb_write_rss_key() in
drivers/net/ethernet/intel/igb/igb_ethtool.c executes ASSERT_RTNL(), every
asynchronous runtime resume of a running interface (such as a link-up PME
wakeup) still hits a kernel warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210153450.1913=
294-1-antonio@mandelbit.com?part=3D3
