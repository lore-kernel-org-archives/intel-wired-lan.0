Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F6C606A696
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=CirtnTNL;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=fWW7cl2i
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0CBD60F82;
	Thu, 17 Dec 2026 18:43:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jzvgg2izsh1L; Thu, 17 Dec 2026 18:43:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 57CD060F91
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533034;
	b=Tf9FtceCvD3hXLo2scUAn1uDg3vVCN1ExPqNgIOE0vOp9aaXGNlsDkC6aA5QOL5RjMIP
	 n/y57HjA+3Zd0WzA5lDb1WuCMVZX2gA3sPMZrLCR48IDurtxHEpoaGX8ug8/uKFQY1Sgz
	 J5Wi9hOUylEsa6VK4YiJMTQKUXISQoW1WvKmuI3H53WmXMwgWC5Wvogf3CDRIop8utE9N
	 qdzMEZ9K2Oe76N4BHCzoIOW8e66nIemnltisF8VH7ID4QExl/dDfhrIB2/zJ1oiG1frq4
	 qBzIPt+y9TdV2dcv52KcEmTA2gpDBHVX2lQ0XO+9FdjqlDHMCaC5AVq0TYrDM518V3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533034;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=;
	b=fTu1mKuBavehhBEspkRAv/lsrC3oLbANrsLTW22GHAmmYkBgl39DNQkoPSPgYRr9cOLR
	 lZgaBgxBMOIy8e2eZgLmhTXgj+NuwnqqLRPRfl9XPQatOq+YX48G+p180wusbNqNIUA0L
	 Zj2BYNPQBnURyRymmpEW6/fJ+dCsKkS3wdQainLB4PS7+gG5HDgQcW0L7Acb0w4EtxOQS
	 6/tOUPYrpDFYji/Wo7CE3KOQs0uIDbjY5rXFdTHrobCaRgzUoihQVcxkbYjMZwp9Kh3N3
	 QmYD96gjVC59wit5KwJ6u7DO5t/GbHkU6cn1vx+kuhxY/sRA/nY/xT4PNicXjbXLN3Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797533034;
	bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CirtnTNLnDv1gM1CPyVK3Nqsprol6ITSW/bCSh3pzOyMn33W7qu+oHhiJswM1HeDT
	 umpExp57S7ud99631uy6IfTD7yLPbxLhztD7O2D/gcdTfAc1DeKhkgs8RDdeH+jb+l
	 o52bpNspushS6cVLbzT5D2J6HBdNCWZOem9EnABwY8A2ezplvdbxzA1GiKTl9zCXbt
	 JJ2hOgt0n6ZhNs5SwcDUfpbtiOt7/EL3bZYcZpwdq48PpDCicXhmvXE+cYcxeYLDYh
	 hv7C+P5cmayj/Hp+xwbrufCZkTZFEZ3CtEHOi2IY+aq+jKORlLZVyHOhJXyjazJO5A
	 ACRvc6jdJCTTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 57CD060F91;
	Thu, 17 Dec 2026 18:43:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 389531BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3606E40CC8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q_2nA2NFyYYS for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 18:43:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 946A640CC4
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52b; helo=mail-pg1-x52b.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=fWW7cl2i
Received: from mail-pg1-x52b.google.com (mail-pg1-x52b.google.com
 [IPv6:2607:f8b0:4864:20::52b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 946A640CC4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:50 +0000 (UTC)
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-ce1bc747a59so960649a12.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797533030; x=1798137830; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=;
 b=fWW7cl2iGumo7J2cZIVYVeWojgsvRqKs9TarFm48t+gw7ZvP6/GnZ3BVXvCAXu4GAO
 1NIgW++9xoA7FfXZcH3G21o6ymE3TBxTcMwXZHPn4FeFXatLz4RUOj3GJc4DYoE1RCLJ
 BHLrx/08UPEN6rDKafsis1nC3MXiFiz8Or5U4LYC+5JlJZ0/GFsMkAxroXyA2/u8Ux4y
 /lxDiyygIOxLrOs31ILeaUC3JSwKoel82sFRFnmS0BryCUza5E56Ll5Zv41OhECu2Qku
 gpyTpu8waV0v87kcWNxSfA14eIAaBvv8hKZ5D4J5vOJsNlaz6KogznL/aO4Z72ihOGWV
 /Cqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533030; x=1798137830;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=88B0uQIlSYHc4J15jHgqREL7CLDDbY9E1/G1tOFbauE=;
 b=KAwWrlmvIloxY5xJH7XVnoL6J0Ux9le8jrFswCjBgpaZSrfvhplRT4g2vWYfqE8f/R
 1arFoW8TNhC/i3tvpvrrIoCLQAUKRWvM0/CO1f6i2O+3dQY2ro8AOhF5mpkn4xqo+9qB
 qxXsgVqy3hP+GMjfJzEyYvpieLAsoRFUKkpaKE/z8s5rIqdx2qpiLbhGD8Agd0Ua0Xen
 6To9TOMuQdD7BgG1GQemfEt0WHfUkMdfzYUrTXKioK6RfuT1m+3OZIFFKp6GiRJbz+Hx
 Fiv+F6YTb/p0a/7XULNo4BWnWH2OorwDwZWl0lgemq9/tUNCJgSqA3EM3QPGMb3+Tt+4
 Tzqw==
X-Forwarded-Encrypted: i=1;
 AL+hErEmTsARShANeN33Y3sGOliyAim/FDmfnA1HFo86b4DYA11McaSu3J6ESGVX/BWKNpMMvOOFDtzkbsM340xmuoc=@lists.osuosl.org
X-Gm-Message-State: AB4q+uE76eVEKQ31Q+rxVgkHyYBcw5ADQZkekD2mNFm2nYRAn2GMDB+b
 7MVKbkYXRedV4tC/87msp8xro9H/XGk3wmey3uK9UG6lvHclbKWjOipMm5Vk2SrbLy4=
X-Gm-Gg: AZFdTZdaiqpMwy2o/93i6hpWxL8reN2d7wQRPXbS5IfPSq9cEftbgyMhrS2A2mCFIxm
 wxhfuMDas2BzXNOzS7LPwC8zdDTZt/JvJzKp+j9qUVOHfXF1VcfBIF7/PAEpeGQ8h/o/Sc8DviR
 GJmk8YoNlKPjpbdEWRVY/W6gm9AlawlCnDVyklO8cZxydWAiNPbkbyMjGyd69Pbo7bvBNWu/K6b
 y7olBRzl1m0S3F2QHFzRhXTgNvAapezwgdQABRdnH5s6SDmAVPUk1UcKih47zTBeYgCbNYI8UCF
 VV3j2HdSDcdR8ueXk9L2xrZ8XXtGRInm5d1Yf/Jrs7wDbFS7rtvmLHErX57yebIzF55Uljy5/48
 6RzsqXTSvA9zCB+0q4002LUEfCQmPqHpVxos10fVTiPS5xXvNNibdGLNXPil0y6A1kG4i7KsiEO
 I99R1O81WlGxj5U7VVgB+LbJwhV2k35JwCy6IGVA/IvkeXYqgt98UfnnePQ+6BeaYAdE3o62wrw
 0TsH1IE1i5q/+ALTI3saam2uTBfPSSijlbcnyo592UC6hT/v2ywHhkJfCgfn8E7yGe1QZVEiCgr
 OEuxfWuXT3oQ+O+Bs7aYr0ptIPu0BIDs+Y2qgBCLD+iWsOq6A+9Srfoa68XEXozoXJG7pZ1c1jr
 dUyBQdTntgS+/EBUctiyzc4/LIJFn9BPk
X-Received: by 2002:a17:90b:5246:b0:3b9:5393:1fa3 with SMTP id
 98e67ed59e1d1-3b96fe68ab8mr2372292a91.6.1797533029676; 
 Thu, 17 Dec 2026 10:43:49 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:43:49 -0800 (PST)
From: Graeme Smecher <gsmecher@t0.technology>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>,
 Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org,
 Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 linux-arm-kernel@lists.infradead.org
Subject: [PATCH net v2 8/9] net: ti: icssg: free the frame copy when XSK
 zero-copy XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:25 -0700
Message-ID: <20261217184316.28888-19-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217184316.28888-11-gsmecher@t0.technology>
References: <20261217184316.28888-11-gsmecher@t0.technology>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On zero-copy XDP_TX, xdp_convert_buff_to_frame() copies the XSK buff into
a new page and releases the buff. The copy is leaked if the frame can't be
queued. Free it.

Compile-tested only.

Fixes: 7a64bb388df3 ("net: ti: icssg-prueth: Add AF_XDP zero copy for RX")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/ti/icssg/icssg_common.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/ethernet/ti/icssg/icssg_common.c
index 4a7d1a6f470b..989e85ab6a1f 100644
--- a/drivers/net/ethernet/ti/icssg/icssg_common.c
+++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
@@ -833,6 +833,9 @@ static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, u32 *len
 		__netif_tx_unlock(netif_txq);
 		if (result == ICSSG_XDP_CONSUMED) {
 			ndev->stats.tx_dropped++;
+			/* With zero-copy, xdpf is a copy: free it */
+			if (xdpf->mem_type == MEM_TYPE_PAGE_ORDER0)
+				xdp_return_frame(xdpf);
 			goto drop;
 		}
 
-- 
2.47.3

