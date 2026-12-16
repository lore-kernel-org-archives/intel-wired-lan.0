Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB1960A3835
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7WCCYd/U;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D+4b8/Wl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 40D31820F8;
	Wed, 16 Dec 2026 10:23:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x_s-JTepvq6G; Wed, 16 Dec 2026 10:23:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A8AB8820EC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416625;
	b=Xh6ozwVKSx/ksh7uLDIr5shPNA6ZBlYA72IUhx9BsdCfBzhS8xTpVEFQxKsXr3ZeDqn2
	 7Sm34t7lxltYTZXNcUjN947RDJx6NO4oV1Pd6Zp8y2Vo0vdTCoba10f6ay+BlB9gphBEt
	 XFzEmYFideQnTT9IIo/TU2rI+V6o8yl5izh1XvkWCLvWukpFNXcoFeKJ7dWELXiv1DB4S
	 +hM8+kfM5KgvGobMU8oqHdqC792N0QdfdKsXW9KTNTkL84HAtcyCtZrQar4k9B3CwuH0t
	 rNTt4S4C6lHwdANaxCpGWy/u9WrzuJWYMiUbDncWUev2GHGyxAHQbsVCTAbGXafVGIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416625;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
	b=LA52JU5E1UAVpD/b7DioieDmDg79k/AKoFaN6eAYZ94BBCrMemJDxuD1aufxtGM4BOLz
	 BEV3F5QtaUwuY0fiwpSt/b4SZpYiCLtzjDDGDVgaEgHGndTLVfjWaw8uwWL12kfw5ebFE
	 I/YRHKBB3tsMUp0J1BFlEPxkVqXOMo+IGSTQr/+OdWCHdlz49Ixj1xxsgYdMoqe92KbSo
	 uvNfycFixX+kneKT3IHxTbpzOA7L0RmfbSu+B0+J2fMZOfmfY2bBJiuHiXmJtGMBHX0a9
	 mTaF6/lEsFQ2QpPCS4+8lUVyMkzVXkWGDAqRecd5seoQ9n18ZAOhk3a1aDeN+s63OYg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416625;
	bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7WCCYd/U0pyJTVxqKQlXh73bS1KaKBBlvA0w4UEqzJ/w5hGJdY6YyWk0DOk0Fj27t
	 BrSQZI9mRroRR/AumFiz/kcptUpdOyksGLLWypmWOP7SFdmkaHn91FZLH51sDTWSEg
	 zGsJ1iVWdOeYwKV3EBNKVw+yBEzmkOQUTomj/GJQpAyzNDaLAB3O6SZydn9vCkl5Xo
	 w5BwwS8bxJTU1yB8IYlkMqemDZXGN4m4o9FjQWc50k07cO9cKRAQyR1by+cw9Exh1U
	 ASBIe/2krfvgJyeh/I41fYzMpF1akbHLCQ1k55sqtdem+g/YtK11HPDNwBE7WcjORg
	 hPixd4gBtmW9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A8AB8820EC;
	Wed, 16 Dec 2026 10:23:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 07699111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ED80A60DE0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cH5fIJ4MovlB for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:23:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 369E2605E3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f45"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f45; helo=mail-qv1-xf45.google.com;
 envelope-from=3rgyiawukd2mtubojhpphmf.dpnjoufm-xjsfe-mbomjtut.ptvptm.psh@flex--stani.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=D+4b8/Wl
Received: from mail-qv1-xf45.google.com (mail-qv1-xf45.google.com
 [IPv6:2607:f8b0:4864:20::f45])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 369E2605E3
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:41 +0000 (UTC)
Received: by mail-qv1-xf45.google.com with SMTP id
 6a1803df08f44-921d32919a3so43427336d6.2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 02:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797416621; x=1798021421; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
 b=D+4b8/WlZfLJrUaNUGcqna+5SWyvlsymyt5M1kf7QaElWgy8zQ4QYMjXs9kOydO4JZ
 DmHvglUv1xR/iu1jjR+gQsrniY5K+NxdVRiK260zZPtdyzzA652LqDG+bWja1RQ5+BvQ
 dq/3yJo10Hbai10jjRdYVylNL4vHz35DRYD91PGyYtjIlEb9WwLffuF2s5CRTqTmqTpZ
 rHpgbUrGTK8i7imNJn2bg4pEzkfPSmFWTXEAdAPEvT2Ruu/y/gdJw1Gs0dTk9Jiz2Y93
 +2EO9j6HrpU7HcDf+tLBD+Y+1BhRKKNqp0cSZxoRvs86vjfj5V07hBV6DFznZqqdtEZ2
 gUUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416621; x=1798021421;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w9lzr5hNEn0jZGEgub2WBEXVIq3J7kueaI0b8/lcg+A=;
 b=lQQbIpD5B7SoztmX0y/mTZ7BSVHJ2Os/JGfIntb7t4d3rjQSRpk2PrddQ4X/DIREj9
 YBQI/+pw2T2VLioiN2nKZzemoKorWVGdr8t2uJb05EjC6BgGZy3SVSinX/mZkjX1Mm+m
 eHWrVJt6FL7RIqtohyO4Z+zJurg1faHMhQVuo4AclgcWO4pm1D9VpcUHKdFDUgaN1SLf
 lFfHhlDPpqxjcSvfk32v130y17i63qLHI9mUYDnflWajRVY3clvn9ZYXgqYn3KETUAqH
 aAzZjNyjvk618KHUUGOaq1zNdRxVyfIkZG1gcBP3ZWzbrEbPJr0XdKjjQgxiVe7pa0Ez
 dIGw==
X-Forwarded-Encrypted: i=1;
 AL+hErFiU4jGIf99G4aqa8zY+VlKzGphkM4j8cc6I5EDfOxJkSF0WZpv+QbgTHgOAvA/9aWRdI9uN0qo4qgJN8USxMo=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEadFnDD/is6TZoQL+oMtNXaujVO/S6zuIJwDxz5+qT+7i5OBxu
 4zxn6sFiJwGJX0ElWtKvRxzs8cKSE8OqCiN5htMcHaC9DDVAfC4req1iBDuO+x3sko0VRNDAiVx
 gyA==
X-Received: from qvblr10.prod.google.com
 ([2002:a05:6214:5bca:b0:921:2874:e15d])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:5782:b0:924:39bb:3887
 with SMTP id 6a1803df08f44-92439bb3c68mr22198876d6.27.1797416620458; Wed, 16
 Dec 2026 02:23:40 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:19 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-3-stani@google.com>
Subject: [PATCH iwl-next v2 02/14] idpf: wipe mailbox send buffers on release
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Sridhar Samudrala <sridhar.samudrala@intel.com>, 
 Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Daniel Zahka <daniel.zahka@gmail.com>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mailbox messages are freed with kfree() once they were sent, or when
they couldn't be sent. Some messages hold secrets, e.g. the PSP TX keys
inserted into the SADB of the device. Free all of them with
kfree_sensitive() instead: the mailbox isn't a fast path.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index dac1d9fc4ab1..f11751d7b063 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -129,7 +129,7 @@ void idpf_recv_event_msg(struct libie_ctlq_ctx *ctx,
  */
 static void idpf_mb_clean(struct libie_ctlq_info *asq, bool deinit)
 {
-	libie_ctlq_xn_send_clean(asq, kfree, deinit);
+	libie_ctlq_xn_send_clean(asq, kfree_sensitive, deinit);
 }
 
 #if IS_ENABLED(CONFIG_PTP_1588_CLOCK)
@@ -218,7 +218,7 @@ int idpf_send_mb_msg(struct idpf_adapter *adapter,
 
 	if (err) {
 		if (!libie_cp_can_send_onstack(send_buf_size))
-			kfree(send_buf);
+			kfree_sensitive(send_buf);
 
 		return err;
 	}
@@ -230,7 +230,7 @@ int idpf_send_mb_msg(struct idpf_adapter *adapter,
 	xn_params->send_buf.iov_len = send_buf_size;
 	xn_params->xnm = adapter->xnm;
 	xn_params->ctlq = xn_params->ctlq ? xn_params->ctlq : adapter->asq;
-	xn_params->rel_tx_buf = kfree;
+	xn_params->rel_tx_buf = kfree_sensitive;
 	xn_params->timeout_ms = min_t(u64, xn_params->timeout_ms, timeout_ms);
 
 	idpf_mb_clean(xn_params->ctlq, false);
@@ -264,7 +264,7 @@ int idpf_send_mb_msg_kfree(struct idpf_adapter *adapter,
 	int err = idpf_send_mb_msg(adapter, xn_params, send_buf, send_buf_size);
 
 	if (libie_cp_can_send_onstack(send_buf_size))
-		kfree(send_buf);
+		kfree_sensitive(send_buf);
 
 	return err;
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

