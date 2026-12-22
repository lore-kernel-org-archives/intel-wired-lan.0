Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A597606A33B
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 21:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Lg7qPFOm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kBC8QyzW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E265A80DE6;
	Tue, 22 Dec 2026 21:22:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Te-_qhAfhCzh; Tue, 22 Dec 2026 21:22:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3591880DF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797974571;
	b=c75qA+6Jy+Xjy+1FMLgirmo60fM5NGIHLAcHxNCvzokjs7qhyaOiLbEOgJ5amoPpGhJl
	 xK8X+lBtXG7Uk/RzGiNiVidv+MoXJxjaUm9OzQxRNC8f8+NOISwJcBETMMY/UvMpBkbf1
	 1PqrcLQVzuO3CONC4jNkvbM7bHvx9OKISDUp+gWkdycrOEk14zfLdPCUMT0UJEMZH737U
	 yO9p8bNd4KdUGsNS/U4nChusfSfRMDXFaSaEnDJqLR2EM+1ExYchnUZXsMwWGPFfV4fYm
	 vDqfgQs0WCA1frePgrPF6cHfeuKzr9Ocl0W2HGW/tHlih1Vt7Ll6XVMAlZWvZPcJMuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797974571;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=HWwsx9KyP2Z28NsGmwBHeKYLRHapJQF3hrnyPLaOJpU=;
	b=tA7JFo96POaLMMsAQBZQo5JkzH9jWN/ROshrlUXc7pWm2/Hbwxj30Ym4u54epQv1DGzI
	 /Srz2LZE0o6GyEmo9XrCi+SOQtDY/DWwy8zNPjyNQnfRvrvWiKEyfPPx/HHk6a0WaDvOx
	 gmSqlQeKqGnfcfX0eDRv2Y0fwi+uBbPlgN17KquJJC6JiFx6dAqLuNhbG6g30id4RXM13
	 6DJO0smQvraUS4QvWrAzKUr1mrlKXFjXdRD291R80F1RQUAlsUxYJvsQgRK49UMT9WC6Z
	 +NjIQ+4naGBd4oqrLG7Wb3Fq2dVIcZ0K6JUhS2+Lx/mI3GtOu2xWW5UqgoN4rwahx7Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797974571;
	bh=HWwsx9KyP2Z28NsGmwBHeKYLRHapJQF3hrnyPLaOJpU=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Lg7qPFOmLI5Dz/gGiML4DEoZtt1ETxi2FXl+ydONp5TkrgRGXvud6MxBQIt+OxoPK
	 Mf/tDRB8hY68opdiIfG94nAjAXmCNhGOdcHggm3HSx8sY75iIg5f7QkK8skD7hWyGY
	 /NQ57g0qQi+rBh7Dcrpy/5eTQyES+bdHgBhm/UybL+B++EARhikLRSoDBQuAXEYa0d
	 YklWDYvF+qH8GVyw+NdHKCMjL6YOPdzzf6F5xGkdfkBOkCEMbQCVvvHNZdLO/42hWE
	 +wlVaP3dXmrv9mHtWNMdNyPP4j1IEtoF/DujrGkF8H2ObgU3+C2fZ53GozEx/Zjtt4
	 bI8hwwyTrbyuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3591880DF3;
	Tue, 22 Dec 2026 21:22:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AF9F4105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:22:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9429740098
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:22:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EeL90AfNvlnA for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 21:22:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BD6C540060
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::734"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::734; helo=mail-qk1-x734.google.com;
 envelope-from=daniel.zahka@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=kBC8QyzW
Received: from mail-qk1-x734.google.com (mail-qk1-x734.google.com
 [IPv6:2607:f8b0:4864:20::734])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BD6C540060
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 21:22:48 +0000 (UTC)
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-952643d2dffso141078585a.3
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 13:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797974567; x=1798579367; darn=lists.osuosl.org;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=HWwsx9KyP2Z28NsGmwBHeKYLRHapJQF3hrnyPLaOJpU=;
 b=kBC8QyzWVY0boRYy9FdmCirpDpaZwRs0jebLJM91gX1CtswUgW0Q67OWJMKvIr+yKk
 vvB3v3Bfm14+KoDSidBuEli86Te/95dB4xZ4+UK2nQI3CzV5w7J/qbrnitbW8DOTlWw+
 /UWc1XT95Yjq5AZL1aqKpjfcxN/FfCjeeO5ufKy5z4GDm+2ZQ/b8A8aLE5J96agblu/t
 5cCO+UsY70ZJTWmLYXYiTL47v0+OQBQqVyHyOARkmGqHifjHBLc7XZxIieftbaFJzZSk
 fsQRT0GCOW1ksTQNtHQbLt57XQ8g9wqxP4pKP8Wci9AobZO+5Q5v2m04pcXhCpg2vSJa
 yY2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797974567; x=1798579367;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HWwsx9KyP2Z28NsGmwBHeKYLRHapJQF3hrnyPLaOJpU=;
 b=SUk9dyFqIWTVWHQjtbhq+heFgly2RU5DlPQO0oa+ifdBZUkpE4QKg6DqAQPx3aiO92
 IrhAgn16YbVE9Jd/KiIqQTVXgsHynJLsLsiCdRjEekoNpsD5QYBDaaKLH6pTTd9Tuvme
 tT38/2psH/MnP+cffNvMtBFHgLapV7XAIjojjg/kyen037ZiIIULX7j0HWMolJA0NbL9
 1eoSB+8n0rMmuuUE6+pJ34ekcQNv/xb54yPds4xxa31VNTIILtASOI8EEsJzdHPufJWd
 SBZ2r6XBAVw4RBqsPZn0Go5wOECCHajyiTp2trmEXn6A+D9GH0z0Gv3QItI83M6CTCyP
 CJWw==
X-Forwarded-Encrypted: i=1;
 AL+hErEz/4Cq6lDY57oImrxrMLYkBcLjYlMGoYCKmYS30HkQvMEaPurPltrvbbqyLmgTwmQ+2nQGwiEurtG9FrKISE0=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEXhsaumEJCbWOTcvAeeLnILKDKxM9mPTm8SRyCce05l/Qz0ptl
 M+4y0q01kHd2nuhLp1ZXrWr7lYDowYaJXJM5j2VbSNxj6VG4+VHMrTwo
X-Gm-Gg: AZFdTZeI23RC4klJ9pHh33a9y/A7agBid84x5IHF5QvDt+kwd0EA25fBTJchBPmNzvf
 Pc9U8DtE8LU4tle8ciZQ7tdv0+TSzyDr5Py4Imb87d1RFPpwdrTZ9CbdWz5eUPygRvDiRfp5DCq
 jUFvJnuWD4rENUdz0UE2Q0uUsM1PpxdyvHM4nOdquPpsF6JxsCv6KViG7aPGmZ/4j/iuaJOTdQt
 k7ncU1/lAM8QKEV3lywxCsaAQ43VHRJuM71Kfgw6uehOVrOxEsJ3WdMxcfU9lYbfKeIxIQtEHsY
 J8HX47mR6gTfc4BKwbD4P2fVMpE8zEK7VwmzDf99X65BLJHHyDSG+002CIp1VJTSO+VFS5Tupq6
 pzMjHGXn4wV497/P6GHOGAa4EfoXlqGw4Pf24oIvdHRxNFmbFYUwJScJ2lvI5DjAywmxgdp2rf2
 PIpLN7eQykwVeX2otBWMxp3z5rRfjKcZbN3mO+qNgNx4DGAO4uMbp8K3UTIlEGYBOu/6SNP9nLZ
 tPO0FboqtCB+xkmYOd6LP5EIK2UABCkBqat+hX1Sz7fY9NkuixvXCPyQrHRlZ90HDUX9KHqXS2w
 6Y3J8jq8vBvAsphiJIFcMvNDT+DncCRxIIXE
X-Received: by 2002:a05:620a:46a7:b0:949:733e:dde5 with SMTP id
 af79cd13be357-9562c6cc5e3mr705349285a.66.1797974567014; 
 Tue, 22 Dec 2026 13:22:47 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-951dc34bdb9sm885063985a.6.2026.12.22.13.22.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 13:22:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:22:45 -0500
Message-Id: <DNRKSGGGC92G.JFR3M6ABMLZN@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 12/14] idpf: psp: add psp work and tx key
 insertion completion
From: "Daniel Zahka" <daniel.zahka@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-13-stani@google.com>
In-Reply-To: <20261216102331.1525250-13-stani@google.com>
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add the PSP work and the completion of the asynchronous TX key
> insertion requests:
> - Add the PSP work on the PSP workqueue, allocated the first time PSP
>   is negotiated and destroyed by idpf_psp_free() on remove, which sends
>   the queued deletion requests. A request that couldn't be sent, e.g.
>   because no mailbox transaction was free, is sent again after
>   IDPF_PSP_RETRY_MSEC: the PSP work is a delayed work. It is cancelled
>   during a reset.
> - Introduce VIRTCHNL2_OP_PSP_INSERT_KEYS (561) and
>   struct virtchnl2_psp_insert_keys_response.
> - Add struct idpf_psp_insert_req, the context of an insertion request,
>   which holds a reference on its keys: it binds the response callback
>   to the keys the request was sent for. At most one request is in
>   flight.
> - Implement idpf_psp_tx_key_inserted(), which publishes the SA index
>   of an inserted key, and idpf_psp_tx_key_failed(). A key deleted
>   while its insertion was pending gets its SA index deleted.
> - libie calls the response callback of a request once, after the
>   reply or the timeout, except on shutdown: idpf_psp_quiesce(), called
>   after libie_ctlq_xn_shutdown() in idpf_vc_core_deinit(), fails the
>   request in flight and drops the delete queue. It also stops queueing
>   deletions until the next core init, under del_lock: the mailbox task
>   still runs, e.g. for late replies, and a deletion queued after the
>   SADB flush of the reset could delete the SA index of a new key. libie
>   only checks the timeouts in the mailbox task: a timer runs it once the
>   request timed out, so that a lost reply in mailbox interrupt mode
>   doesn't block the insertions.
> - The SA indexes of late replies, passed by libie to
>   idpf_recv_event_msg(), are queued for deletion, unless a reset or
>   remove is in progress, which flushes the SADB.
>
> Signed-off-by: Stan Iliev <stani@google.com>

Acked-by: Daniel Zahka <daniel.zahka@gmail.com>

> ---
>  drivers/net/ethernet/intel/idpf/idpf_lib.c    |   4 +
>  drivers/net/ethernet/intel/idpf/idpf_main.c   |   2 +
>  drivers/net/ethernet/intel/idpf/idpf_psp.c    | 238 +++++++++++++++++-
>  drivers/net/ethernet/intel/idpf/idpf_psp.h    |  16 ++
>  .../net/ethernet/intel/idpf/idpf_psp_def.h    |  39 ++-
>  .../ethernet/intel/idpf/idpf_psp_virtchnl.c   |  57 ++++-
>  .../intel/idpf/idpf_psp_virtchnl_def.h        |   3 +
>  .../net/ethernet/intel/idpf/idpf_virtchnl.c   |   3 +
>  include/linux/net/intel/virtchnl2.h           |  16 ++
>  9 files changed, 372 insertions(+), 6 deletions(-)
>
