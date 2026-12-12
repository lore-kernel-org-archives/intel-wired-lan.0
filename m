Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235EE606A329
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 02:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ptCUyYyN;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ky8OCjIJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 00294812C9;
	Sat, 12 Dec 2026 02:40:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3jgHHdHWD8iU; Sat, 12 Dec 2026 02:40:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 60DAB8146D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797043252;
	b=Zf3Yf/yyOKGDQouasw6ThkyRUOJTEj0WLM/T4LyLGhyh1P7nz+RSimGINcF/9lFhaP3L
	 K1rUlgmoV9WGRaO03bnQmuJ0kiCCmSDyUwaSGijz2VLl3IVipvpEYMepO4rmvhVjOGU1Y
	 ZxdDE7Y/Bw9J8RTa48w6cFOEzToZorWiiTzxLQEEjGhou8/HP3Op4b6zVa1Ocv1qRZBNK
	 hz9W/jUtBfxhkqsi3qs0zZ3dAkuf/alsXeoHqKAdndanqkFAS7B8ejDsyvueedOsJ6UtQ
	 IY89AGxZd9p2Pr/FyP9U3g1bG+bJdOISKA2nxzYNzcFIiCVIA9hfYnApvQdZWQPCNhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797043252;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ne5baJMQNzVFyw191SQU/8gpuD+N+uVPhl/aLRldI1A=;
	b=U+HHSi0Hf1ZNez4aQQ2TKm8dhSelLN3Pfy9kimhqDLCC6R22Cj4uh41zPbiDO/KO/5cj
	 GZ/e2P2cttkPebL9qsxkGWSimzobranzGq7qboPPkgwDccfbrlR7L0DyzV6r4RS8l3quH
	 eH2+ZuVvsOSROOef6CiTBj5uwnrymNcv+Z4rYVQxzZXnyCmd3xDbuw4yRIkT1rdhl14c2
	 0lprEDdMrjiz1yHXxAqt9whW2Jeb+z5U4ropn4xBghSsmZun6Xsnu8LXZlj7OsIkrTdui
	 5uyHSIbzYB8ULM14fuZzFxQ/gcJbiMMWyiNMAZ3DR2HcfJXGLceIeM430oqdkYcgv6Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797043252;
	bh=Ne5baJMQNzVFyw191SQU/8gpuD+N+uVPhl/aLRldI1A=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ptCUyYyNK5ZVVe69a5RexDVWivduWDPO5PoLCiC4902g7AlQeqbBurRJh8D75H2Xz
	 NPy781rI5/HZXlXdOvcg0UWU3c88cfsdaX2uFRibMva2nexUI1rVeKycwNxBdRdfix
	 HJ9engj3NVJjrrjfwuYMZOTRwm0P7+TObQAVaAPaM5mNjUKp3Tfm6cekTbAoeTcADL
	 8ygoOPIG22UnYW1QNMlbEW7Nwg/483qgCGgVAk0RTKGAeLUyCbtaUUyzaqtQNEtv01
	 +ux9Y4IOddrzWWaqrd6h/bJnKpneta/gjLzath150GYKv/4bC/YjH9pOyu9YZQRBW8
	 F+8bwNHo0uiKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 60DAB8146D;
	Sat, 12 Dec 2026 02:40:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D9CC36A
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:40:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4AEBF40C04
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:40:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 81afrf6fWOyq for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 02:40:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A88CE40C03
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::548"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::548; helo=mail-pg1-x548.google.com;
 envelope-from=3lrqcawykd2krbupfbnvvnsl.jvtpuals-dpylk-shuspzaz.vzbvzs.vyn@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=ky8OCjIJ
Received: from mail-pg1-x548.google.com (mail-pg1-x548.google.com
 [IPv6:2607:f8b0:4864:20::548])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A88CE40C03
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:40:47 +0000 (UTC)
Received: by mail-pg1-x548.google.com with SMTP id
 41be03b00d2f7-cdd97f89731so795342a12.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797043247; x=1797648047; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Ne5baJMQNzVFyw191SQU/8gpuD+N+uVPhl/aLRldI1A=;
 b=ky8OCjIJS8MfNSFEvo9HHu0uG3WDbAX/PZiSD5hXjZRkcqeXTB2bBhzZQg9mBOzclq
 oEhBu/m6PKO0DKg6ZyLD19wU2WSkpbTc0WTlTnBsV/OmYQBPnM/KilOyCyTeLN/GXWnJ
 yF/HlcENLvl35uqMTAa7S4vjv6ShhDGTrpSR+YsUB8PowyRRMoJivK2Wkq4VNAKJR/Pw
 0VTdCR6yeRPeKzaJ6dla5OnnECI77V7z6ukUVp4UX2eann2v8/miM7oH7NORXQfpVV+D
 AZimfl0bT922SRhTz6p26fcRHsY3/z/ucaZDaesr0ZRlfjuI34dyV3Mdp6caXzCN9MAn
 biwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797043247; x=1797648047;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ne5baJMQNzVFyw191SQU/8gpuD+N+uVPhl/aLRldI1A=;
 b=Tqq4TJiz1illXDjZC5bnd45bLlwKNEIchoP2p7RLiXRb84lP55uS5yU//hMnTghPtT
 OSbV9Fppxcvbw6C5LBC+B+kGnoJUpGKP4GGj4mKERVDzS3+SYDhvR2OpHRcadyDVWny9
 sNBp+iggRfcnkcBp4cx2aJBGSxz1AHfHqlFtO/eDM1BPoFL4QFBuZ8h/f61D8WlOYPj9
 i0+XJXofIJIOpA0Z+L6KR9FVZ62bF/3uSRaNG4uF5D8T9FYxuDL9asj/lDglM5HDEgln
 sJIgjgqUIm1dPCeAWREUiIRFKi2wWemLpQz/EgJEVhoDWZvHtqAxQr0Zq1D1oMReHpKY
 omIw==
X-Forwarded-Encrypted: i=1;
 AL+hErGqNsRJff1snDBOaPSzYQ2VuE763vUODFK/cHFF6EEWeZ0pdAcHQK5xK4VV/Ty3MGhYsslqrhdPA+kNsw0dthY=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGH9vQ/jqbILNPVvy8jAiaK25BVFqzafN/oEJzvkKXLlEzjAuGk
 mshFv3nXHtKQj+Riy5a5rZJf5oYlWvTMcQjuIcDXzigbkIAaBW7r5OiA46zi/OJPh8T+cYCX+O4
 BLUB2oA==
X-Received: from pjnh19.prod.google.com ([2002:a17:90a:8313:b0:3b1:c68:58da])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4c8f:b0:3b3:bcc2:6f8a
 with SMTP id 98e67ed59e1d1-3b8dd7b10e3mr476397a91.35.1797043246536; Fri, 11
 Dec 2026 18:40:46 -0800 (PST)
Date: Sat, 12 Dec 2026 11:40:30 +0900
In-Reply-To: <20261212024044.658783-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212024044.658783-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212024044.658783-2-kuniyu@google.com>
Subject: [PATCH v3 iwl-net 1/2] idpf: Avoid double recycle on empty packet in
 idpf_rx_hsplit_wa().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Madhu Chittim <madhu.chittim@intel.com>,
 Phani Burra <phani.r.burra@intel.com>, 
 Sridhar Samudrala <sridhar.samudrala@intel.com>,
 Brian Vazquez <brianvv@google.com>, 
 David Decotigny <decot@google.com>, Li Li <boolli@google.com>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>,
 intel-wired-lan@lists.osuosl.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When header split fails to separate the header (!hdr_len) and pkt_len
is 0, idpf_rx_splitq_clean() calls idpf_rx_hsplit_wa() with pkt_len == 0.

idpf_rx_hsplit_wa() invokes libeth_rx_sync_for_cpu(buf, 0), which
immediately recycles the payload netmem.  Execution then continues
to the payload label, where libeth_xdp_process_buff(xdp, rx_buf, 0)
calls libeth_rx_sync_for_cpu() and recycles the same netmem a
second time.

Let's skip the header buffer overflow path when pkt_len is 0
so empty descriptors are handled once by libeth_xdp_process_buff().

Fixes: 90912f9f4f2d ("idpf: convert header split mode to libeth + napi_build_skb()")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v3: Check pkt_len after !xdp->data
v2: Avoid incrementing hsplit_buf_ovf when pkt_len is 0
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index e3a68b4e97d5..4f4c7b488b6e 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -3698,7 +3698,7 @@ static int idpf_rx_splitq_clean(struct idpf_rx_queue *rxq, int budget)
 
 		hdr = &rx_bufq->hdr_buf[buf_id];
 
-		if (unlikely(!hdr_len && !xdp->data)) {
+		if (unlikely(!hdr_len && !xdp->data && pkt_len)) {
 			hdr_len = idpf_rx_hsplit_wa(hdr, rx_buf, pkt_len);
 			/* If failed, drop both buffers by setting len to 0 */
 			pkt_len -= hdr_len ? : pkt_len;
-- 
2.56.1.987.g2ec0ab4260-goog

