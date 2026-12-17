Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5ED606A6B8
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=69RcwJyi;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=BYSoFJsb
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8A61960F77;
	Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uA-ySBp5xPNS; Thu, 17 Dec 2026 18:43:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A18BF60F88
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533026;
	b=C2BuzPcCgT3KrC1lBO77NfOdFyXcb4O6E1UEIWGdDGCWtajMa4kt7KlBUBxB4qEMaygv
	 ZlVHhMDf/tw4tODAk/4gJvK+4bfbzH158M8gh9DsjKUloNxk6Hlho4MTHVig26NJVrCT9
	 nt97ak+pHNw7dDdpTLm7W6myprfZWzqlFH3BVcggLGKeBh+pXLz/A2OMNpa/h2BVeuUye
	 rfDufoYZaP+mikvgeKFDcPb7YRb0KfKCrn1wkrxvjnUjaKA5tEQ/Ei+3BeMgud1AboPF9
	 lPuOSuk3F3XVZznpriMcHgF6d9XrANcXF6u0jsDCULg2TfhIyWf4KJ7W53M6L2LT+vQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533026;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=;
	b=EREywSSlvURsF80bAMnalMJxve7MPoZXS45pcQIqehVuq4ZdpUFUDBCKG6o8ayzvvPR8
	 B5B3xccrNY/DNOWK68cwjDD1tDQ7I7wRfWwzbIqW76gLvu97XTg9PHTSLU862mMuUIUcX
	 arU8DDPyGhqO6ybdM1VcDlX28tYjjJUktGpu1KUJ1b/U9h4MZ/pjGfTUFOfiQ2dWDbFfb
	 kQ7MpYTRpktNzU4t5FyeKra5PFdD0WzG8Wb/GbfD96XSnhNwajnJQiBNBSBxvp0igMIWq
	 qSnHrGStunE6J3E4UiLKV6eXhXQUBggqTT20SmcE0Lb/6yyr0dBhxn8s4YofTw94lQA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797533026;
	bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=69RcwJyiTuk3BMP9mVT6JoD0RjxckGIOolExcu+pZGLVqs2wCsk6LU3Bn2emreo7o
	 6EEnR3+C3Ve1uux9R3ac/vESirqBb2US+a3+Jl2p3ZbWM7HTI5VI0yEBlOa8FD7qSO
	 e24e+l0vB/xbWV2CUHpPKpJ5zBy6yZUCNQopkrTVl7P5gQI/+RiSI4Af1Tk3oSUll2
	 gkzz51M1naMrJcWVk+T1clGflS1vR7aE/5wBCD40pGXid0rIBAdEbPTidMH3C6Upuf
	 KSEe176rGQwIWq7iTCmxHmk7pG03PruXeJc92Fr7SV0HFIl0Okt5+QXQH7nYKiTnxm
	 9TTvBwQgAnB6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A18BF60F88;
	Thu, 17 Dec 2026 18:43:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CFBC6F3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CD0F240CC9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qw104_l-hMUS for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 18:43:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1D96040CC8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1033"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1033; helo=mail-pj1-x1033.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=BYSoFJsb
Received: from mail-pj1-x1033.google.com (mail-pj1-x1033.google.com
 [IPv6:2607:f8b0:4864:20::1033])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1D96040CC8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:42 +0000 (UTC)
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b58cdb9088so473657a91.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:43:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797533022; x=1798137822; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=;
 b=BYSoFJsbpQWA7xC8W6O+Itjv7pooYG0zXcSZHomqzyLHY+uE/fTLFJGW6dUlP8OL/3
 hOZIb/yPGcLB86tvDPqXYp6JPXjkSQ42UQav2gZfh2m4cHm8XlvmmM2zKcYL5YU+NEYK
 /IL7Y+v1RGI8dg/0Om9v7An5srPDbHuW8RCotxjTjKCbjaSsPlPWGCvlA7PZMavbPz6H
 cZwrcE9XQu0BCYn95Q8spiOyhZe2H1e0xyhQbwTeVU3XfYxKKfOjd0lX6NlZWclfGDEf
 Mog2qI0GMM1tuer37bXIL+kTa2gjX9fF1m68Wv/EFkO21HRxh1TOpfQOqvuWipsTZQDu
 2yqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533022; x=1798137822;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=04NH2deC4eyveeXVnJMbFPuQ7OzjmHhiNE0RPFTSjm4=;
 b=vNKgaIBU06iEC5cdHPsSi7rsGx7ivTjNryYT5YRdK/eTN4NOeqcunfAb23+A7e95en
 YKMyk0xgEi8J0VjmK8DYEmGHR7W2+eGJ+ZxqPdYFtrUWuZ1ZLRhbJY2oXC8ER1uGJPWL
 C0CV4GDPhFpHT5h5WQ8uauiob6oIBCTCmJnM2LcTFijihXGA+HOPp7OJq37CJwib1yer
 DG11ZIH9KZ4zEftkID1KTYOPTOeMrbs/GCA6beGKeW1VdjsQ/Uc5tPn78nXjoWZh9VbE
 m2YiWUcDI3bzXWG/mwVRmXGN6VJc7ij1obwSfT1ZIMsejtkGJTjc6XjW6nJEER+bTVJQ
 1qtA==
X-Forwarded-Encrypted: i=1;
 AL+hErGpbaRZ+SqAX1lK9oFA7j+xg7TVCC2IMmxBmm6fh1FDC+kK/7h7pz1LqSz6ESboL+ilLjPjmmPamV0l7t1oOYw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGGKyJSw1PLlymgZKMN5B9BS3FWY60bhR1aQOrw11TBcKAxmocV
 mZVyKjDbpYj3y/X3iSULrWCKtOnVb6sWlf2ZR3dD0+/vNdeddB9DvVlNMvcnITsdoig=
X-Gm-Gg: AZFdTZe+BsAwmiUFPZtyFKdFhvWjQt3Xm4aV3v9ad/MMbkVzLbC+vB5eQBkGMalXqVS
 iRFNcafYKDMak+dTb9w02NSTHN8Ll6oIW1wf3EZw/DaR3gWpF2tCvWOvG2gm+EQcyOc7XweYsy7
 jg6+uim8bVHiFrSkx2PYV3umFtg1IqIepzlOMuBm9SB62fRBIEs2Oo22/77eApovBRhP/iuzQlv
 vZhmagRXqcAwW13J+BfjiK35rGir9zGiIjyxV5if7WOSW+JG+K/gQM+bv/XYlteNrI1fSywRzzH
 X2RlW58OjGUVLYZ3oc++CfL6KtS2HWUvBjqHJldpk2G5SUveMEy2g1gRbCtOfCgBrLG/fHOZXaY
 ApAciSJlq5/qNWcy81oliJp0/90vAeTEPdDMxo0PXw9TJLThHjMUKmH4f8qqmYXPzrzds2+c9Nl
 T1+nzCepGrXg5og0mBrb1azoPAQgGGkiBMYN6Ke4AmciTsYZiayuFTWDweNNZRNSDTsscUFnVoS
 9f7IomD3NN6rfBsbditN4KIf8pPVPAxxUNbJpZqnAz+//kzquBun69ZxN4sAJJyOLhITOB5+NLz
 FNpn64mKWQlBiTleEm1eNfPDy4ToRUxn5uTKNh7Wk+DYDng2zMxJcJlI+/3IWGyptM+bkuthjGw
 QRwujLx/UlRnI
X-Received: by 2002:a17:90b:1fd0:b0:3b9:732a:576f with SMTP id
 98e67ed59e1d1-3b97465778fmr1694685a91.17.1797533022107; 
 Thu, 17 Dec 2026 10:43:42 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:43:41 -0800 (PST)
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
Subject: [PATCH net v2 2/9] i40e: free the frame copy when XSK zero-copy
 XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:19 -0700
Message-ID: <20261217184316.28888-13-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If i40e_xmit_xdp_ring() then fails, because
the ring is full or DMA mapping fails, the copy is leaked. Free it.

Compile-tested only.

Fixes: 0a714186d3c0 ("i40e: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index ce56fb32bcb9..2a51fd482033 100644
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

