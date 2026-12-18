Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB809606A32D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nhAHloc8;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=gVFLhBO2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CDEBC6102E;
	Fri, 18 Dec 2026 20:30:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zuYWo9Sx2415; Fri, 18 Dec 2026 20:30:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3CC1861007
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797625814;
	b=LvejanAwI0rs/iaoydqo4y8o6x/9T9ZtSV4PF+9af5VLIEhP3HD9+1V4yoCCJdYfPY5c
	 UWPKy1Lm5Af5w3K2MA0cYSIlTV3NVmKhrFmWlab8M0/seBpMvbTyImGyQ+pnnKfh7DuSU
	 jX0ggC5/Tn1bW3mTDTp3KNDGeXffpzYqsQMXZIkwuCPz6wj6kJrrenNqDKDKw15quTyDB
	 0QdLtZzDp6Pibc2BbK7vNMJcuuubloSzQLhamAWL33fEt83j/Fv4zchD25ohuyErnQfaN
	 w0VL9789eIjphL1mi2AaZ3SZY+bIzWyWC7yx5nR8Qd8u8SEpKhl7CEis10LS2W+8ixg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797625814;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=;
	b=knZ1x1PghgeYQP0Pg8eOOR+B9qCbWYV64yF4u9LFCUTGa9ki/HbHTtav4T2Yr/5Utt9j
	 iQxbUXyEw2mGxk1Ose1u5WSIsdko3hTQuLMexOhdzHmkSu6la5xOLnANvAcnn7G03O18D
	 ihho7otUv6/fkUBp86e2ScdZG7rhTmKDdFR0AqfoLurg/F8J4uvqx0qt869w/8ofdTg6e
	 zb12TeE0F2EsnDrsEru4FYqNYikwUueAGdbKfRvdYwhk2A6MxK1CSx3QKDtBRwMDLZ+gj
	 JMsgmc6wSqBY55b2WbF49jLoAfdbVCgadYI/TtMdNZUNV3IGn7EJgCkvVrK3rx4ZQ3w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797625814;
	bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nhAHloc8ZkQwWQnBLszRPoHQXOXh7rBLbYAhtN3EhfYmhZJEA9Si9kDf0jTg7TFHB
	 Vbw1TNc2FpEOuWCZJiJgpHGl57YEVaxqtUXpeVTzO7hrIcrZvo1s/TNtFnQXPmh713
	 J0/qDE027gqv/uQ75fEdADI1/g0vk+sL6ZFGOBH09achWoHu/rUq+EabtPymiObTms
	 3v09eoycM4UGI/jAylI8ZeE52qhuMatDbmDmH0iUN2MIyXaFQyf5qvoOG7eW/nBbAR
	 BDPkBqDXSVVKTYKRD2jTiyj8mZMSw+WlV5w+bLaCS0USsszsP/OGg040y53Q0NdiLS
	 MvMReY0bajw0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3CC1861007;
	Fri, 18 Dec 2026 20:30:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 02A90A58
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E87C240070
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n3fdV8wS_uTu for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 20:30:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5EAA740286
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::630"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::630; helo=mail-pl1-x630.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=gVFLhBO2
Received: from mail-pl1-x630.google.com (mail-pl1-x630.google.com
 [IPv6:2607:f8b0:4864:20::630])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5EAA740286
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:11 +0000 (UTC)
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f1a4443407so12434695ad.3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797625810; x=1798230610; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=;
 b=gVFLhBO27KXV8Szy345qAK/McahVH9XMsaXfmrv+3za9IkvwlNGDjq+6aT+jt9oWwj
 9BkH0Vj56lrjyvRq3O/BGJ+iaDrrEX04f/7asW4uGLeZoE4pCV4McJAyqEhturA/XmJm
 mRr7QbMRw92EZ3DzCboKmLpvRy7x6qhPg3Uvcsew6p2eBnyHXANtINTHEshJ8VhvtsWj
 yYII1TTWHp4mf/3Fma41gjtmW924oQXbc+WNWfFzLm/uqD0wKaqA6TAacdgg1m455Td9
 BtLPts70MRsg9GkgjnvYZM83GQ4i6KNRX0nIHhBV01UXyXCX8DxYj/mPOvZU4F3KrZcE
 Pe5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625810; x=1798230610;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SxkJ+/Iz6XM3KxB7kTwwJUL+h2ixxOrwyrj9bRR7mQk=;
 b=wV8njLaiKF5b0NlCgdRYQjhr/uUvqdkfEA9T5Kv6E9fkdyqqItVCuQtV20yzPYNavL
 mFG/Ry6rtM4kxKwl/HiKCZfinVvnkehXmuzzXDH/afiZlsO9W6SSeEU8p9qwsRVCkHK2
 GL6uBfNIIXK7ZMLWG/3fN4JRl2Z7sQGCfJWiyDywkA1PDGAEOy+zwWWUTQxK/LPiqDc2
 AaCrDfq8Fn6T7nq8QEkN8GNyZNyteBEFfNw9vwue8rASi8GqMJpDx+bPAwoxoJs6BLve
 JL2kDCv5B+ExIP3/YUPhQ+ynLUmYK6vIoenaSH4uPV4QG3kUbTTSwpuCUTK2Pseyv5Lb
 6lcw==
X-Forwarded-Encrypted: i=1;
 AL+hErFgC82N8G6FlPsL2QnaWwKfLUj3AWBmoSQWXeBrTLkZdbbz4T+jaJzqU+eKks68Pbe34cNEyWKX5PF2jokQNpc=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHyPUu1SY3ECU//m7YZy7jOluZSknwQLgPs409jrK7fzDbUyGlr
 HL3Dw8DcrCtD/svUgFoci8ZiJCkz8OEsMVTlcLcqMfMSXR44XSGry8x8/sAWeEcFZIE=
X-Gm-Gg: AZFdTZc3V4IPilWcBFl3eAx3vI67kF1qEaJ4io/6fOuH0Xl0uuZTDC0MYTIfHyk7673
 LMiaPIFr3Sv0d6OwTE/6BcxTUeHg/HopGPr114L1sTHcEcjMpeDGphlXHWeTt8BNc+8MWKipfpu
 972QZIwwZSCy9BocUqCfsdttxmh/PESM4PY8C+75OSlpoW+qRM1IJCV/9pjli989c2vFI4hslkj
 ko9sBt2DjGlyDvpBCvQPbg/PfwPfuvjOESvrb5GnFdK14QHWcxAWnTgCcWRgY4VMIdmLrf31XmL
 UBFdSHN0DXJHl25mFKrIWuj5R7BhYnJCHpOvFVafEOhXyyOnJrdRO4tv2qA7eSHummUDTVKctGT
 487f8wwxNagS5fSj3DBevZVyk5scvoE+iKKhoa0HVHBDmtCn2krgXXqZrhjhC9gcRo46lTGMGDA
 ok+kTdqITyoAJs+dYQ9Ld6fVf8JY6AgSLkrmvEnmzqAtFW+u6HNQiKXTyk9dReHFGcqm3PUpeQL
 rmP2GKS08CeGMXmNku1G4CtXZbBHLMYFzFTCA/vvDNRvTczbqWPqpDt6UkA1eSjqUs6E8bALNXS
 aN62OWC3KSbg//RaIe8UeWXiTZi7us1J3cGQWrCGMO69/OEOqi7G1KCknTCBCZ+C+5//8GPWy3m
 DISKi4XVRGHVjXlNddFlew++bO1bKUXBpxjk=
X-Received: by 2002:a17:902:f64b:b0:2f1:ac49:7e28 with SMTP id
 d9443c01a7336-2f548ed3edemr61285885ad.43.1797625810320; 
 Fri, 18 Dec 2026 12:30:10 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:30:09 -0800 (PST)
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
 linux-arm-kernel@lists.infradead.org,
 Lorenzo Bianconi <lorenzo@kernel.org>, Ankit Garg <nktgrg@google.com>,
 Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>
Subject: [PATCH net v3 8/9] net: ti: icssg: free the frame copy when XSK
 zero-copy XDP_TX fails
Date: Fri, 18 Dec 2026 13:30:02 -0700
Message-ID: <20261218202953.3275-19-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218202953.3275-11-gsmecher@t0.technology>
References: <20261218202953.3275-11-gsmecher@t0.technology>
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
index 4a7d1a6f470b1..989e85ab6a1fe 100644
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

