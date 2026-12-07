Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63A1606A33B
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 10:21:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=VWDFb6u4;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FDPf9mS5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 89E9E406A5;
	Mon,  7 Dec 2026 10:21:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rVJArlzuhZqD; Mon,  7 Dec 2026 10:21:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C1BB140662
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796638918;
	b=le+pyjl+4dQXHveV4AriCoct2PrW0TcqHdEofTUugoE9oDFWw2asZ21Dr/tN/VuOM1en
	 imK+uCw0abDe44bVwhh2tv1EpmUPmve1hrL4J14/rf8by6NlIebIOJZ8/ApwU2ELy2fX/
	 sb5HrYKn4x61Oxpsq2eic7FH/bgXLwrsqcbuj+4EIOpBjJNeX91PulMCdp/rOBRhuXZGt
	 Tw085tmvB1V61qhsO+DtU4ip4MFmyV/3kFSr6r/I/ytMeNPYn1y2W1lPvZE+RF6EaPz2+
	 z2lPAlEzJBdOepyXjbt47u/5O5t+h96Ja7z5DsM/yYS0y2M6VrX0ph0AphRWxilL+hg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796638918;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=1OU0J/aatHMz16yszRzGVZR3ZCi5eEzWcw+nsGq0T/0=;
	b=iiq2YnZW8pa0ccAVVutTXTwS0A0tXNtz223njymo0xX1ol9IcJEH8z1NmbtOvJUoi7yK
	 dMpfAVD2OSP41X4HMy678CnVipRMwepwbVt3BMF49dbgPEdbu8RDAlD3kBRx948KlEI1O
	 RFJQd3B5KIU+IJG257BOAxm8/pejF+DzlPVRKRh5h35AArliyPpul/HBDZXbEPtdRUCLr
	 /Ha47byeg3Quy4xndX2ZkopPp9WDLPSg7BythIVHKE5bunUZPCOxWCoQsYZQmkRcIwPYm
	 gaDGBoQ15iShkkUZfEy87NwcUfFyX/qdG7Pbo8ffWIzO+0Ph8RAvhMN7zhcBKbkxbDQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796638918;
	bh=1OU0J/aatHMz16yszRzGVZR3ZCi5eEzWcw+nsGq0T/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=VWDFb6u4+n5Gk30J51DSaAh5uJMpfbOkB+9Sj+cx8EeCWyE8Cgd3O1elEP0g7TCfc
	 K+QRXc0+4ID18yD5w4jKixwaST9iknosBBkJxIfMXYMSwuftVC6cGRfXTFX03RI4nk
	 AR4uKJPrUrIM751AZh/N2kuXemPQWSR98d70MEzcQrVFipV2B8AxLNHBPBmJcGatc0
	 xUa25KcClUJE538yUGOcdCFseOxDY67GuhyX7fdVa85U+qObDlyxgOp/PtFB8iA1ef
	 J1EsDE9BlWIUaoqQReA2Dqf0hzsBW4eDqQvgsvJ4JNZ+cDgt5hR1cVtEv+M1jN9zq8
	 MbBK5hTrpuR6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C1BB140662;
	Mon,  7 Dec 2026 10:21:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5D83425C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:21:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4F6406066D
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:21:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yne2nbjSXobI for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 10:21:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4B3C860618
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=poros@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=FDPf9mS5
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4B3C860618
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796638916;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=1OU0J/aatHMz16yszRzGVZR3ZCi5eEzWcw+nsGq0T/0=;
 b=FDPf9mS51+VQ2zpt9PuQI99dsgKSa+kg2FxFau4y916RhTA6MWhQcF/Tg2St0RJWsNwgGb
 PBEab9Ax0IyzeutQRsNt2tJigYtbg96FGgceMr5mgkRT7wjTciMczo2ebBP9lP431kvMOs
 u6fBDmv26Cc5VWMGSAOdKjWM5I8Pjh8=
X-MC-Rep: binary re single
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-407-4qxlEsJDP7exblLePUalbQ-1; Mon,
 7 Dec 2026 10:21:49 +0000
X-MC-Unique: 4qxlEsJDP7exblLePUalbQ-1
X-Mimecast-MFC-AGG-ID: 4qxlEsJDP7exblLePUalbQ_1796638906
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 82D901802573; Mon,  7 Dec 2026 10:21:46 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 2E9761801A7C; Mon,  7 Dec 2026 10:21:39 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev@vger.kernel.org
Cc: Petr Oros <poros@redhat.com>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Henry Tieman <henry.w.tieman@intel.com>,
 Anirudh Venkataramanan <anirudh.venkataramanan@intel.com>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Jesse Brandeburg <jbrandeb@kernel.org>,
 Preethi Banala <preethi.banala@intel.com>,
 Kiran Patil <kiran.patil@intel.com>, Dan Nowlin <dan.nowlin@intel.com>,
 Stephen Hemminger <stephen@networkplumber.org>,
 intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, Alexander Nowlin <alexander.nowlin@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Ivan Vecera <ivecera@redhat.com>
Subject: [PATCH net v2 10/10] ice: fix unsigned stat widths
Date: Mon,  7 Dec 2026 11:20:27 +0100
Message-ID: <20261207102028.1027184-11-poros@redhat.com>
In-Reply-To: <20261207102028.1027184-1-poros@redhat.com>
References: <20261207102028.1027184-1-poros@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: jaEN3auyhAhVhzXS8Ext029rzpIGZf6s4EGZAJf1mgg_1796638906
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tx_restart, tx_busy, rx_buf_failed and rx_page_failed in struct ice_vsi
are u32, but ice_update_vsi_ring_stats() fills them with sums of the
64-bit per ring counters. The values are truncated and the ethtool
statistics exported from them wrap at 2^32 while the ring counters keep
counting.

Make them u64 like tx_linearize next to them.

i40e fixed the same truncation in commit 3b8428b84539 ("i40e: fix
unsigned stat widths").

Fixes: fcea6f3da546 ("ice: Add stats and ethtool support")
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Reviewed-by: Ivan Vecera <ivecera@redhat.com>
Signed-off-by: Petr Oros <poros@redhat.com>
---
v2:
- repost directly to netdev, no functional change
- dropped the Assisted-by tag, the process documentation no longer asks
  for it

v1: https://lore.kernel.org/all/20261002130752.2597259-11-poros@redhat.com/
---
 drivers/net/ethernet/intel/ice/ice.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 432da05c48c08a..a14e290ef27aff 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -345,10 +345,10 @@ struct ice_vsi {
 	u64 tx_linearize;
 	DECLARE_BITMAP(state, ICE_VSI_STATE_NBITS);
 	unsigned int current_netdev_flags;
-	u32 tx_restart;
-	u32 tx_busy;
-	u32 rx_buf_failed;
-	u32 rx_page_failed;
+	u64 tx_restart;
+	u64 tx_busy;
+	u64 rx_buf_failed;
+	u64 rx_page_failed;
 	u16 num_q_vectors;
 	/* tell if only dynamic irq allocation is allowed */
 	bool irq_dyn_alloc;
-- 
2.56.1

