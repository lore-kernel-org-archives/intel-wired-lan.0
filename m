Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C40606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue, 15 Dec 2026 16:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ACM53kjB;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=TXkWGTd4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 16A6340C60;
	Tue, 15 Dec 2026 16:34:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m9cM6EZ7AWYK; Tue, 15 Dec 2026 16:34:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4341E40C84
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797352470;
	b=RxfymLkvQVlDn/3mYUY+kHuTfOiDKfoeFK2MRN92uahn8sOn1nJ+4TEiq27FYeEwersv
	 wR6rpUJ7grXFzucvk3LeBABO9PGWRP6hUnBsYCUCZMfA9CIef3dVkuasXa4CNcHb3phgq
	 t9zs02zV4qVD3MBaygoAZcrlMRtmS20j66SejIIFfNUeyD8kNayF5hj7hRKlerFj+WAz9
	 xzyriDdYg9DXaLVRNvcz53XlVZGYlgHA1BZPXvpsoIGvXFizd68/9gT8JQgEMUbjx0IC6
	 HqP29e4o/uUc1Hmc0wlCaQzhTmLwdNvWqVDzcWug1sSEutEZlzd3UK7qXVT2PeymeHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352470;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 Received:Received:X-Farcaster-Flow-ID:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=thVWuILMrB7b9J7ckwUZKJNMNYCKMb97gxYfK7a4Gmw=;
	b=g3ABzJeBXZ1SToslkc4TQHawOwNvEiv79kOBl+ZPh5toMSIBgIsLYtZolhApXDVb1reE
	 BfmcSBnVqDT3TZEU8AKMb4hdOfSehpwc+mnn4s2D+BkYRK0CxOgbw4FUqz78qy1HdyPcr
	 9ZIiXKv+wkiQ9wgsHpO24h1ObJXUXp9ZJTwoiXZ04PjdJKM0ry4fuSgtTj1/lLWkbn1Yw
	 V+1bovFYkd7SV+MtV2/c6+9O40Udd3gAUC6/uN7ltF697U4BZBmHdwGvb3MaQXSMh9BI1
	 T/KmVYa3/Lc/rQJ4c/+ITaGjrWLIlCGOVoLOUuRNqHRwja3IvFtIy7uJG0vC7IV5KIQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=TXkWGTd4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797352470;
	bh=thVWuILMrB7b9J7ckwUZKJNMNYCKMb97gxYfK7a4Gmw=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ACM53kjBxk28gZQXZ8EvxbFIrmCsCloOAlqxkJ/Mdf79OMDF8UBzyGZnFk1awaj5Z
	 0Xns5DlV5LjQh75ZPuIpp+adCpvoi1TB+SwotIvpROup9gUoCkfyO3iJbiYb8kpLN8
	 RdExfBorN3r3LjemlMsH8PZLMx9KsNZ47A7uxomIDHFwnudMEegoul+49aYN/QoNxp
	 PPEEkjB2oACUrCWiPz0rN+/33xT1CUL94zAEotqZLtZa3eddDDl0H6fEiawuA+2Acm
	 cePF539F4wdoJaPGdWH9jsTXCc6bdgDBr9cDcImz+v/Kak/LTCW3ISCpD/BfZyQveH
	 3BtnDyWI3AXwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4341E40C84;
	Tue, 15 Dec 2026 16:34:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C8115D3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 23:00:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AE21A40629
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 23:00:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uIlcM71FphI1 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 23:00:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 712F540627
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=52.26.1.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=52.26.1.71;
 helo=pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com;
 envelope-from=prvs=801e77dc6=aarnahmd@amazon.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=amazon.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256
 header.s=amazoncorp2 header.b=TXkWGTd4
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com
 (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 712F540627
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 23:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
 t=1797289203; x=1828825203;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=thVWuILMrB7b9J7ckwUZKJNMNYCKMb97gxYfK7a4Gmw=;
 b=TXkWGTd4xK4nHExhRo8exp6vbKaomqw/YbCjCXnl5o4/FTxPf99KbQHn
 j0cdpuIB97/8wdVFIPKOAYlil2l+7DsQiezNa0O63sSUywEB2fbaoIeWg
 vvmDatCkx3cC4YVEJUitLNKhtpsV9+ojrY2riSY+TNW8wT22AzakBmGnl
 Y3E+/5SQTLgznhal6tDehLUF/aHNTNHo7oaMbHsINdt9a9MyMH2BSad9t
 fBo0GeUs4+BQ1IrupB9uwgFsXQ5AdlthllnfAGo5md38hvNhduakBYgYz
 ZhMLCRcXeNY7DnWM1IawqyTp3GTGfqWlwncD5lxfaeeZZ4HkHFrrYXsKk w==;
X-CSE-ConnectionGUID: YtmgMFeBTWaN7clYsQKeCg==
X-CSE-MsgGUID: ozQI3oPEStmDmC34D1+17w==
X-IronPort-AV: E=Sophos;i="6.29,101,1794873600"; d="scan'208";a="37021813"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO
 smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
 by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with
 ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 23:00:01 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:24034]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.58.158:2525]
 with esmtp (Farcaster)
 id cc28b404-be36-4867-8804-bf230f88db0f; Mon, 14 Dec 2026 23:00:00 +0000 (UTC)
X-Farcaster-Flow-ID: cc28b404-be36-4867-8804-bf230f88db0f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.204) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 14 Dec 2026 23:00:00 +0000
Received: from dev-dsk-aarnahmd-2a-95203392.us-west-2.amazon.com
 (172.19.38.251) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 14 Dec 2026
 23:00:00 +0000
From: Aaron Ahmed <aarnahmd@amazon.com>
To: <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
CC: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, "John
 Fastabend" <john.fastabend@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>,
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, Lorenz Brun
 <lorenz@monogon.tech>, <netdev@vger.kernel.org>, <bpf@vger.kernel.org>,
 <intel-wired-lan@lists.osuosl.org>, <linux-kernel@vger.kernel.org>
Subject: [PATCH net] xdp: make room for skb_shared_info in
 xdp_build_skb_from_zc()
Date: Mon, 14 Dec 2026 22:59:59 +0000
Message-ID: <20261214225959.31720-1-aarnahmd@amazon.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
X-Mailman-Approved-At: Tue, 15 Dec 2026 16:34:29 +0000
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

napi_build_skb() puts struct skb_shared_info at the tail of the buffer,
but xdp_build_skb_from_zc() sizes the buffer with xdp->frame_sz, which
only describes the XSk chunk and leaves no room for it. With a large
enough packet the copy overwrites the shared info with packet data.

This was hit on an Intel E810 (ice) with AF_XDP zero-copy, 2048 byte UMEM
chunks and MTU 1500, with the XDP program passing full-size TCP frames to
the stack:

Oops: general protection fault, probably for non-canonical address 0x36316e6f6d6d6f43: 0000 [#1] SMP NOPTI
RIP: 0010:skb_release_data+0x7d/0x120
Call Trace:
 <IRQ>
 sk_skb_reason_drop+0x4c/0x120
 ip_local_deliver_finish+0xdf/0x100
 ip_sublist_rcv_finish+0x80/0x90
 ip_sublist_rcv+0x19c/0x230
 ip_list_rcv+0x122/0x150
 __netif_receive_skb_list_core+0x295/0x2c0
 netif_receive_skb_list_internal+0x1c2/0x300
 ? ice_clean_rx_irq_zc+0x528/0x760 [ice]
 napi_complete_done+0x79/0x190
 ice_napi_poll+0xf7/0x290 [ice]
 __napi_poll+0x2a/0x1e0
 net_rx_action+0x131/0x2f0

Make sure the headroom, the copy and the shared info all fit, growing
the buffer if needed.

Fixes: 560d958c6c68 ("xsk: add generic XSk &xdp_buff -> skb conversion")
Reported-by: Lorenz Brun <lorenz@monogon.tech>
Closes: https://lore.kernel.org/all/20260512152658.2818805-1-lorenz@monogon.tech/
Cc: stable@vger.kernel.org
Signed-off-by: Aaron Ahmed <aarnahmd@amazon.com>
---
Tested on an Intel E810 with the ice driver, AF_XDP zero-copy, 2048 byte UMEM
chunks and MTU 1500: panics without this change, runs without a panic with it.

"xsk: respect tailroom for ZC setups" (1ee1605138fc) is already present and
does not cover this case, as it only reserves tailroom for multi-buffer pools.

 net/core/xdp.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/core/xdp.c b/net/core/xdp.c
index 1d679e8fd..dc421a61d 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -740,15 +740,22 @@ struct sk_buff *xdp_build_skb_from_zc(struct xdp_buff *xdp)
 {
 	const struct xdp_rxq_info *rxq = xdp->rxq;
 	u32 len = xdp->data_end - xdp->data_meta;
-	u32 truesize = xdp->frame_sz;
 	struct sk_buff *skb = NULL;
 	struct page_pool *pp;
+	u32 truesize;
 	int metalen;
 	void *data;
 
 	if (!IS_ENABLED(CONFIG_PAGE_POOL))
 		return NULL;
 
+	/* frame_sz leaves no room for skb_shared_info, make sure it fits */
+	truesize = max_t(u32, xdp->frame_sz,
+			 SKB_HEAD_ALIGN(xdp->data_meta - xdp->data_hard_start +
+					LARGEST_ALIGN(len)));
+	if (unlikely(truesize > PAGE_SIZE))
+		return NULL;
+
 	local_lock_nested_bh(&system_page_pool.bh_lock);
 	pp = this_cpu_read(system_page_pool.pool);
 	data = page_pool_dev_alloc_va(pp, &truesize);
-- 
2.50.1

