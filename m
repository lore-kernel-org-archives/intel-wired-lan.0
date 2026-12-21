Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43910606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=LUboJVur;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zm2K2PfY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 20268608F0;
	Tue, 22 Dec 2026 13:45:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Z2l1v7xuVl-0; Tue, 22 Dec 2026 13:45:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 637CC608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797947152;
	b=r8A0Ebeb5+H7NeZRMQ7luZwZTCGuv5IKowdqL06deM7w3V0ZSKanZo+8j1tCq+vzP+UH
	 GJqD5TMw+vkUGS5wuQ1x+uVsEKIHictv0p38DlEkDBIGE/CT1SFuyEwh2etBtSKJI372+
	 Etp4J+MXfMISYolyRLpxEtfvUcivyHh6l5Os3NLAevnC2d/MA7MBpIMVtTsGkOC902ZpL
	 tQ/YWh/qIkeA1BDEsu8tCaDbHOBxyUgTmzXTgs4zP4j3vz2HRa0TGZzDY76LXtP3tLbOL
	 +1BjpfkrZHvwi13GtJ0RLFoBGJyAUWWAiny6iJhSebjz91mLe7gFAO92E2Hys5DKUuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797947152;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ekcjw0wyukNfox7IjpRbh5M8GyaIQP5JKhWL8IC9mZk=;
	b=TkJ9ngfIjaXLHzHIE84VuS2BeJBEZSMObKbFS0S0dtzHn+ntbHQIx0UAWSwl61KA46bM
	 TWwbC1IF5VIvxxtRarkCxkgl2OfrgiQpf+SrQjdoplsYXtTS8dLvzp4an8WEz39XlLOhs
	 6pGgyJ/uBs4nKtJ7/OZDi7hDmU2/BwwdzKfNTR4InCIz8+jIEZiYwXcNPMIN/j4JOKvxm
	 lE0uTBgGCa5CdDee61jYkyVcb4VDEIrsZuYBsjfo0JHkFxPzs00xR4BQxJhNTy6AvjRXf
	 ZwILajb40UlLghtPp50yvr2xxHLxnJhLFguYy0Xo7689vj+FqG9APv31Pk7L8dT0dsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797947152;
	bh=ekcjw0wyukNfox7IjpRbh5M8GyaIQP5JKhWL8IC9mZk=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=LUboJVurRnrSRcwjEZaF1/CvW5I1Q01UX9mMO3zYYQSEPeJB3fGSoaLUgqLv7QHvu
	 qrj1//Fc84eYLAIm8xUkn3GSmNzOOyNRIgeXopLjJ9E8JqLJFHeOHCuTExMt7l+8H+
	 lDMUrLOXhBHtiFQWljdbD/N8553SpacEpEKnoU8lqxIu87454LN5VVOLtLYFW8sTNy
	 H09IKfZw5+YjpWDvZeJiIKQaX2Tkl1h3Sd1T6zBu/weyuI01YMd1MKsXBeS+Iubf62
	 xJ+F2ImWzOO6+EdRNK9pSnsrbONOP2bH0S9R2FKV7aY4WFH6jm9WGcGXz5DOZSaClH
	 oBfLfX+uFF8Kw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 637CC608D2;
	Tue, 22 Dec 2026 13:45:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8ABC235E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 23:56:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7C17F4053D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 23:56:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LMxAB5_miWCy for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 23:56:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 98C0240538
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22c; helo=mail-oi1-x22c.google.com;
 envelope-from=bailuyao1997@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=zm2K2PfY
Received: from mail-oi1-x22c.google.com (mail-oi1-x22c.google.com
 [IPv6:2607:f8b0:4864:20::22c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 98C0240538
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 23:56:30 +0000 (UTC)
Received: by mail-oi1-x22c.google.com with SMTP id
 5614622812f47-585faccec3dso105400b6e.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 15:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797897389; x=1798502189; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ekcjw0wyukNfox7IjpRbh5M8GyaIQP5JKhWL8IC9mZk=;
 b=zm2K2PfYEiG25mDHZfpraJnUP1ivUPvQn7zFzFPyIyYI2yC/4+DYBGxF/SOv0ugcKp
 jk/WLjTajdnHGpC9pr1u5HH+ANDpPXqRSBrmwsHJVlxQlbDFyFfxfFGli4zcdQgOs8W0
 ISAUtutkw1Bh6OrO1e69T5vQYbVTLbIoO91CTZ0CDfjvOMJjTpMvZLRRQ1gSsXkCBRZY
 TsYR9/X7dO1QByMTSWE20dP67aQHkJWxASwIPh+WQ6ROXl8aJTemzGj+pmvpiNzYDR54
 Mg+BYYZg1Gf3clCdXk6rKL1YaS1zkczl7tnXQ0h7hrFXi/RG411VnDHUjN7pg+asb5qE
 8FWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797897389; x=1798502189;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ekcjw0wyukNfox7IjpRbh5M8GyaIQP5JKhWL8IC9mZk=;
 b=BwjGIAFJ3/0fI8gsGmwhmN5rty/Yo0IOGvs2kucUyYHK1Rm6XRYMS/7jpreSShp34V
 f8PIGlle5/i5E4Kf8d9hbEEIYA+RcTTRIjImtUEm2IfuY3nHTQIn0FVouFFcebkoY/OO
 30mIyn8NalsMZMsFZcu1MwY9DX2cX5Xof8ldG6+kEvZMdFAsRdGpfjAowWr5B3wSYQFG
 CpnAM3BxJNz53OzNga76bz8RuyuvpRuS0iYUWYT6CYwzQwoRRimkQRErqkYfDkFLR5NR
 ZegPrT9OP7Okd7gSaNjGox6SzEfIAGPKq+V+6uVCdPf2mapzGjcP61C3UTpbtgOekl1Y
 0MiA==
X-Forwarded-Encrypted: i=1;
 AL+hErENTWH1rnwXkOaJaLUqmLZfQOYVVcxDQFklZtiKHwAcoBQng+rIBNsW2nQ2EzZeFUL8booCKDYXz1KC2iHn0TY=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGjBLlZYGyD4Hk48AIChA+X9qcnHilFMhI881b5UeZr+OHii9/r
 BDG5tyoUtp2CNNuUKqWEL/k/3wAUX5pltNtgu1K5TwfAAP1qv/Pg4JBU
X-Gm-Gg: AZFdTZc0S+pX7PfvRGaE1lmT5WzEf8xQe1dygNf7Ij62hjHuS1BRr97edcpwP7VDB8X
 6eWHfa2SYyjAF0BTwib2SpjtOShKoOzlNTrJTTnMyp3jIGLt6IJVZV7xvJfeDLNx1lcGtc/ePjY
 +8xVgc0w7kzcJj+GpCMEdGwTntiR5IUAeV8wywziYbP3uLdYM7iFclE+NWRPbhXg5MnWko9eweB
 +LNuo6RKseenBh9aXt47RxuobsXcTS2CS9g80NV86Ivqlv6+T+v7t/PPPmTkBeGpAZftBS0dM4v
 gw6piOCPACmdomaOJdwQpYuT7paQVGHpDKDVILv5DZOoIZeEsp6MdOAd02YcFO9K9A+2Gh7mjPF
 Z6BxyCutiPKit8RQtPTmLeSvFr7e6ARKDgT6vwsNqKFX4qHylrqEo7DTYLVhoOq9GEg99b+RrhN
 /QNThLzjsOkj9zTWoPbrx7pT2sVnmpN3xJtHo42+HfEFmFptSo4JCeeXxdUmoqslrjlymldkR3Y
 YTvScAJnk0Xi0Qdhta75iskjH8OFvFige/mwErFpDgetr6wwd1iQQpFhTw4A3o5f5IWr+t5ZDdY
 jYS6G+Lzv/8lk57fr9N4XJhZy+Fg/P8fFvKRR4mbmsjMq82cl0NSSC//vyabxIcg6tVrFMhQCka
 TkI3ZFmjX66Ib8WTWedA/rMF2o5ZjYqtyN9Z+0R4=
X-Received: by 2002:a05:6808:2209:b0:57f:d85:2393 with SMTP id
 5614622812f47-5899a08c60emr387747b6e.8.1797897389213; 
 Mon, 21 Dec 2026 15:56:29 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu.
 [131.193.35.125]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-585664aad72sm5898940b6e.8.2026.12.21.15.56.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 15:56:28 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Ahmed Zaki <ahmed.zaki@intel.com>,
 Marcin Szycik <marcin.szycik@linux.intel.com>,
 Simon Horman <horms@kernel.org>,
 Sridhar Samudrala <sridhar.samudrala@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH iwl-net] iavf: fix u32 filter leak when the FDIR filter limit
 is reached
Date: Mon, 21 Dec 2026 23:56:25 +0000
Message-ID: <20261221235625.1020881-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 13:45:50 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

iavf_add_cls_u32() allocates a struct iavf_fdir_fltr and passes it to
iavf_fdir_add_fltr(), which takes ownership only when it links the
filter into adapter->fdir_list_head. When the flow director limit
(IAVF_MAX_FDIR_FILTERS, shared with the ethtool ntuple rules) is
reached, it returns -ENOSPC without taking the filter, and
iavf_add_cls_u32() returns that error without freeing it. Every further
u32 offload request on that VF leaks one filter. Without skip_sw the tc
command still succeeds, because cls_u32 then keeps the filter in
software, so tc reports no error and only the driver's "Unable to add
Flow Director filter" log line shows that something happened.

Free the filter on the existing free_alloc path when
iavf_fdir_add_fltr() fails, as iavf_add_fdir_ethtool() does.

This was found with an experimental script that looks for functions
that return the result of their last call directly although an earlier
failure path in the same function frees something. We wrote it for a
research project that turns review feedback on earlier kernel patches
into search rules. The hit was then checked by an AI code review agent,
and I confirmed it by reading the code.

I have no VF to test on. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c with a test module that builds a struct
iavf_adapter by hand and calls the unmodified iavf_setup_tc_block_cb(),
the callback cls_u32 invokes, with TC_CLSU32_REPLACE_KNODE requests (one
IPv4 destination key, drop action). After 128 accepted requests, 8 more
were sent and logged one by one, and then 20000 more; all returned
-ENOSPC. Without this patch none of these filters was freed (2792 bytes
each, from kmalloc-4k): over the 20000 requests kmalloc-4k grew from 288
to 20288 active objects and SUnreclaim from 11692 kB to 91772 kB. With
this patch each one was freed before the call returned, and kmalloc-4k
stayed at 280 active objects. Not tested on real hardware; there the
path should be reached with hw-tc-offload on and more than 128 "tc
filter add dev $VF ingress protocol ip u32 match ... skip_sw action
drop" commands.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 623122ac1c40 ("iavf: add support for offloading tc U32 cls filters")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/ethernet/intel/iavf/iavf_main.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/net/ethernet/intel/iavf/iavf_main.c b/drivers/net/ethernet/intel/iavf/iavf_main.c
index 4de3ea8525b3..e5b01927d435 100644
--- a/drivers/net/ethernet/intel/iavf/iavf_main.c
+++ b/drivers/net/ethernet/intel/iavf/iavf_main.c
@@ -4344,7 +4344,11 @@ static int iavf_add_cls_u32(struct iavf_adapter *adapter,
 
 	fltr->vc_add_msg.vsi_id = adapter->vsi.id;
 	fltr->cls_u32_handle = cls_u32->knode.handle;
-	return iavf_fdir_add_fltr(adapter, fltr);
+	status = iavf_fdir_add_fltr(adapter, fltr);
+	if (status)
+		goto free_alloc;
+
+	return 0;
 
 free_alloc:
 	kfree(fltr);

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

