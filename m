Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33EA60839D0
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 18:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Ff4Onn6D;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=Oek64v5A
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A28F5403B5;
	Mon, 21 Dec 2026 18:39:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BO6J3R1TIUz6; Mon, 21 Dec 2026 18:39:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2A78840412
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797878391;
	b=E3yh4DpCC55ywdX6tdnLLBlgeTnjpE6zpAJnKZpwkJ1Y8IF1Zlzl1n0zOlDaEqS0DVi6
	 vIfEMbJOFzBootBry5t6EYgtYC1bNRrKnodDirzvRxUqwVkGLeiEP7RzRSD6d2xyaYnqQ
	 uHweTLwQMsn0wSZq8p9nR+vUY07JYQaEcG0OKxS7lckowFJ0KiSN8OcL9SnEXvsDu3RBp
	 OuieV18DRaQc6mdrotEeGHqBKja5XH0MB1qh7esDxUSuUtP6CQRlRYUe+/T7RJ20p3WgS
	 F2wvG+3kFzoYEJvvyTWZFFP4ruUMEY39AoUSfWptz69xKq3Pyjy6EeaCA18xF9icGiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797878391;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
	b=F6mWoUGWAos7OB4FUzkb9XkQLv+O9gSbuVDUNgqHIoD8c7KodWp2MOFBIEJ54aynLn/y
	 wRxf4MpeC+wdz+6XM0UlZs9lBYUgZXO254w5Ip/Sdy4aISq6oYsoOSc8s4jkkSUPtOFr0
	 DzmUDxT20Dr4CB7K3eYOrwmE2NmCoXjK1wuKuoARojtKWMoXNP8i3tnBTQDyP18sKwwYS
	 uV1Nximzt7+IgkSi3t/Pm5Vuv4b960mbebn+VuVeOCWnUXF8gcIa9NBgZEMWfhsra542n
	 c1pa8HGyvcy/b7tZg6rd/WYXr7cCakMyOwAWlSEFav05f/p51OxfIFMroIe6uiD7VLw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797878391;
	bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ff4Onn6D8vx75yqekez64k5dBXd9MMK9hBqQCkl0qZT4/3/3w2rkYZBFqu/NzGccu
	 ZJQO/YrVo7LEddtugmMLoq10EomsMG7YfZpstSPCQFplU7N121HwckAXBQaNToegqP
	 t/lOPQHQ/jRxLLXp14N59oDoqhSgZuZRPPkvV78V0diU69O+HlgAQFntK3cBNvGNSB
	 uf9YRXeuq775dPLntxRdQOCuhueO2RR/+NoU3X016xgIHNzCoBdCAFsrG0vZqL3oS4
	 jpeB+4Miql8bdymJP5gBpMEyVYAGKDNg9fkBq6WSBC3m3lbdiZCzt2bJNv3kfeKNs4
	 mUf14EBJhLZhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A78840412;
	Mon, 21 Dec 2026 18:39:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id F17452F5
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E2552606A6
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q7WT7vjdcntL for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 18:39:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0B5B6605CC
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1036"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1036; helo=mail-pj1-x1036.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=Oek64v5A
Received: from mail-pj1-x1036.google.com (mail-pj1-x1036.google.com
 [IPv6:2607:f8b0:4864:20::1036])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0B5B6605CC
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:47 +0000 (UTC)
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b9c5e97dbfso1214214a91.0
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 10:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797878387; x=1798483187; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
 b=Oek64v5AzcskNUskpBwRs9rBt2qYyTMTERrUhyl0yL4EuoJ8CZnpttda7Z1SlZuQNe
 JUaG6Ve2fhAN0Oafzzca5tkGWGH99cTNFuAeE2RN3DOyESmAmQROjJcc2xb4NCO4lSwZ
 no4K5WdJKhgG7MQuppcvtt+oHAsczE8uvo7YkfAuMJBLbOEwnY23tTgvITD9Dg5ap2bD
 3wmsa0AxxlTmNhdrDunX85x8XXbqvWXbQhQkKH4/G2/AIEfRsrQgXJwMYL+go2SDLTGr
 EtDZyyJrxJAwhnCmJABpvnaDz+QSgfPA0flatcRn1LQqKEB+0IX0gUBfv7eoxHtppw+J
 XzxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878387; x=1798483187;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
 b=PY3Im3o3OrCav4aU3WEZYrPRHDSAg3pB3yog9+ho6pRR3gf6e+Ez3cMj98QitzFRbs
 cvaO26dmaLNdwbvFqAkklBKzc44mrVRf1o0P//9lEzb3Ie1o/UwDrygzx+G+KVb8InDY
 6S59fQo05VUJEmUXCi043wtyBrYVdjGSrmxjDo0iANbWKjgc0OzsNxkvvSRTpYWl1hA3
 LPzYyduIzAw/rJB/8C6m9hdqmM9C1OfywLGmUEdwlXxRnPb5vuco3xT7O6H0o2R7lLz1
 cyMOQs/VB0MCIvQj0qgqtbZkvmibK5bvaj31eOyOlYlPZr8T919USu9meumZ0KE9dD6O
 Dayg==
X-Forwarded-Encrypted: i=1;
 AL+hErF4nvbQADGtY3zNHnOhxtgLDXpZzyaCjuee8rwLQoZaoLQczzZxh9T4pHZZUL8xstFAe3c3n3W9iDaJyRhD3So=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGx+3iQunS5EqidXDGBThe0h7lvq9/k/Tn98rAni6ztZZM23W4b
 YFizPU9fbWBY6Kv71Sh7cNuvSBIGeamqXr41j5yfnLzucGGdK4FxyXz29hnorJJwVjo=
X-Gm-Gg: AZFdTZfE7BP69sRllwxwh2TuMJZSSrSLJslj3jay5yuVP4kBZybY7vthEID2keESNoi
 TB06qKX0J7fNvaoZUmKG1Y+IRsKrDv2GgOp4eAmMy1CJK8SzSTlYY1tGqJ3W+I2ZGpQTKdEkVW0
 7cOOMvqit3Epn/lUPWJukhwj5YpgtUxqGmi44EKXODbXQZ10fBpnBDST/mLV6U1syJpel9g05AJ
 ydbm5caNpaSlzSX1hScU2S08jc6+P8jZ9rlbzcNbEjJXZxZ50iXJWMGkwHT09fp7CM1PyscIN4C
 HvB/7sjt1OvtN5sd6Yi4W+3V1cgxWzDPO0McHaVfB1IzWf0p0AS5ndmGUD3jq+lLP2GkeMNbtt7
 jHVUrYTOROq5yKj9X7OQub+IZBYXkRNlhng4Gwqegq+dBAlNzaXgpBB+utYk97PRLy62h2Dak0J
 RdISeqs83SssYhPPXQeCvkHI8vEMDr/oEeYL39fbszm/hSjwxfFn6yYZIq1eOXv7mPtF4UWLupN
 Ikt8jNDW8IfJ/RKKnV7sM/UuMSImGByPIrYJz5erBbiBitdPXnXBzrgshvqPdm2vpg+yQQs3ojY
 98d8+MlgzCRedT9ZEN6JD1B7CGT+tVHiBPLEFuIp63kGYyEybn5khQeIDT9ZqZJdlSkA97QEerI
 2EAl4GrR3NAnc1HKyqLkz+06BmbOsH1YwQow=
X-Received: by 2002:a17:90b:3806:b0:3b3:c04e:4b61 with SMTP id
 98e67ed59e1d1-3b9b692517cmr5843889a91.47.1797878387079; 
 Mon, 21 Dec 2026 10:39:47 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:39:46 -0800 (PST)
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
 Philippe Schenker <philippe.schenker@impulsing.ch>,
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: [PATCH net v4 2/9] i40e: free the frame copy when XSK zero-copy
 XDP_TX fails
Date: Mon, 21 Dec 2026 11:39:30 -0700
Message-ID: <20261221183927.15351-13-gsmecher@t0.technology>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If i40e_xmit_xdp_ring() then fails, because
the ring is full or DMA mapping fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index ce56fb32bcb9e..2a51fd4820334 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -2246,12 +2246,20 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 
 int i40e_xmit_xdp_tx_ring(struct xdp_buff *xdp, struct i40e_ring *xdp_ring)
 {
+	bool zc = xdp->rxq->mem.type == MEM_TYPE_XSK_BUFF_POOL;
 	struct xdp_frame *xdpf = xdp_convert_buff_to_frame(xdp);
+	int ret;
 
 	if (unlikely(!xdpf))
 		return I40E_XDP_CONSUMED;
 
-	return i40e_xmit_xdp_ring(xdpf, xdp_ring);
+	ret = i40e_xmit_xdp_ring(xdpf, xdp_ring);
+
+	/* With zero-copy, xdpf is a copy: free it */
+	if (unlikely(ret == I40E_XDP_CONSUMED) && zc)
+		xdp_return_frame(xdpf);
+
+	return ret;
 }
 
 /**
-- 
2.47.3

