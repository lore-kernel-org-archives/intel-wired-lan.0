Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A0A8606A338
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mBQqiH4N;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=YsEyjsmF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6E25F61003;
	Fri, 18 Dec 2026 20:30:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aC-B6GKHmUAJ; Fri, 18 Dec 2026 20:30:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C71F86101A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797625806;
	b=kO0Wep7X3RHYdNeLkEiOdILo92rWS9Xks4pqI8CyO8WYE2nPYOnKZVspD5hlpC5KdnqU
	 yTQAw0riCXhUfEA0towb12U4nJLS2nXvccO9T5IL3EWC94piYQhZ+CYDQtPEq/P2WP57L
	 R7uu9B1lC6KAN7JeDaV7zTOeTS705Is3awiZutqwVkzPebpFyiw/4QOR/QmAwWK6KPIwD
	 AgKfu+9UUojKe2JGY8ZHT4lBnan1qNFcZIJEXc0LtoAR6U/bj8UfWjQhmAzX6yRnvMtLa
	 bY7PhTkUmRQixUewKTcT+6hiFEealm7NIkAiYswc0vi9JK7HlldaMMVtzyE5PG4MSew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797625806;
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
	b=kSflwR/m0vt0BhJ6AijstyezrljoiDHO004d1KNdiRPFRp1gZ0LigpSCNoYf1mGfJkFG
	 ZfFZPYEp+hWZod/xyWyW+8+jn4JW5SXmfgEnSLH341aJavGF0LhVfAOmEYdV+ssXqMVlj
	 /pJS8KVjt6uT3UiV+nZZ2vlgzNgPJUwR9Yey+mTPS4V6QeT8Ls5zkqlJZE/myhfNn8otv
	 kCr7149tNVq36tM1t6Yeh6PFc6hxelfm1EoetDJu8Y6nP11AAzSFO2MfRctz2yTnk6bMo
	 dBP/8GbUmaFThpXPaH9CaEQ2/jAdnCUP7lf6fnelKk7SxS7SFB7uVebg9fxeHykSC2Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797625806;
	bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mBQqiH4Nj6pseTs+Fg/Y46w91/0/2vh0UxYhBPEItKT0VsjGv1kjJDn8IYvfSgGTm
	 b5+wU6ofvzenrrJ4eM06z1LAeKUqiD08+zvd+LfZ+PwN5CI93aMpYQ1kS+AAqUt6uB
	 AajtRoP6lcED+h/4+NyORm+jPmefnGLj+4jyKDoBjoY8oj/1sq1oVraiI6Xttv7Z4l
	 nwGAEUdlwVlWzAMvNJAtt6h/eaeOB/bHckbHIxmSois4JRkunnqiLlWahNtvgrySvC
	 rj6szjyR8gnxUmqzolvUURwvmxUExTucDic0A4VcYgrQJ6twNmnwJ+DncRCZMLF5lg
	 +ewxPNt2ExFYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C71F86101A;
	Fri, 18 Dec 2026 20:30:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A1D3CA58
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 86FA840297
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5MROUrGsevi5 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 20:30:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DB06B40070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=YsEyjsmF
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com
 [IPv6:2607:f8b0:4864:20::632])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DB06B40070
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:03 +0000 (UTC)
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f533bc59c2so16029995ad.0
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797625803; x=1798230603; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
 b=YsEyjsmFGGSG3FTkva1+FlY8lx6bLab/W5NtHzCpCV4KpaOI2HsgAb1gWX2JQNHyvK
 SM71rgoV0M8FvK4cIwNLtvc1oZyBXD3sW5gvqpnVEECuE38dHQg0VheFB8RwAkH1uLB+
 MBSUWQfhxHgOvsXmGApKk3HwtQbiizL3YCpryRQxo1JB1+f3eGmADHMHkomIK069v0ZT
 lOtIobCZbH2cZpY2ozSqa2mY2/NrDcpecQoXomNdbaiat9OaIdpyVvi/Iz+VCR72UeaG
 gaWiGai+h8nNm5TLeI5YEZixXLHXwem8k+LaXXM5fyE3vkCX/kWubWWzrBYfjlNYwQM0
 vieg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625803; x=1798230603;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OXIG02yP6Ww+J21xlfyoj/KKjSYvV8Tmu/LP3UCdoxk=;
 b=n/YQrGrvJpc69qEipw6Nzo7F1vMVe2b5uQLCQ40HKbnMKtW6DKH5dla6FzF9M1W7pD
 rJwb+f+0bFVUZgggkp7fw7Cu2tri6FdtkUaCzXqtn6KSAmAG2zl2dd0SIizxR/H1ObrJ
 X7b0VOyOGDBMGg5R/jFzn8adiMDplRUXfn61QPKMU4DJB2HMJN55OBzGCGHr+pvF6hNf
 SAaGerG3MW/sH53bQfQeFoWwwUhtqwQP5Y0lN/ROJJ7cTYx9rJXNP8stOdMVxs5f5ncv
 3PhjkS/nVJDZS7ZovDiZMfxViJn4vjoZdAiMj8lk5AuhJpVWYah8azw42RApx49EN/eN
 cw9w==
X-Forwarded-Encrypted: i=1;
 AL+hErEHNfMBF2KdJ1D7W3jZBuQtwQjMrB89JAQjcj6G0nm9R3t9C4X8r7bQ151ftB7HLc5NxVzs5FFK8o6LaqGB98c=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFno/E2kSxv0rzJVEJ+HHsdDuPOvPGrKCDpoESDMxPE14Ji6Y9I
 5XrKd8HPqgM/lNk+yWq4Nq0sl84Cu/rz1bPVQIHHj6fEXilM03JRE1RnkQnzD4L6LMs=
X-Gm-Gg: AZFdTZfM1Wt66shhNJno7r8Sv6PluqcmAAstICiICg0wy2PgpBjtbew93Uy0p0pvHBG
 uBpuPDjH1HUIvRuXCElu/Ri8gXfesgqttcksv2kbdGbVgYbyuNVApo23t7nkFRphnrEcFeCqEwK
 Z2XQboVqrjQytAC0jAsPBisCzfSuZgeA9YumQtosTG9HjWMyiYDTCcHJetfc2us7DegHkcA0lTM
 t5XuwbM/e+XELnSacwSod8Xt75vuS0aZ7/qVypmf0Hg6TmV5VRFPc2WYzwJeRkT+xS/Z8dww2Dx
 aKu9x84RYdqn+E7DlcLPuJkV3b9mz8dO8ONKQ0mi/Vjyi1jrPfHPy3+r3n/O/0Mitsnb8f4kY9v
 fONh0GGtC9YUojfdmGxhe3cuVEgoIRA5KlYxV9kJ9hcBKej2FpiEE8Oo+/qcSf2YuYQm35Gpoc6
 yY9B5HLTEGlEzH0Si6b9kMjqQb8eUAT/+hVq8W2LGcpzjxbCNNovEwXHE0v+1gk15o9nHp/j0OO
 ZtsVUTLwYDMtH4CXbJOfj4UHcmO/LbaIwqy+0syEgS6K6AxEdbB9vP7KFaaKVw2AoWX2tsDh+X5
 kf0m8KiMYIbQj22njnU4khbCmb9qBD0i7YwQ8IUPfWdkLp0lNOH1KEXFHjoy32VjHjqqiqCVItP
 KDdaCvxsTIiQRXw==
X-Received: by 2002:a17:903:4685:b0:2f5:33eb:ac24 with SMTP id
 d9443c01a7336-2f56b44eb49mr30747295ad.2.1797625803028; 
 Fri, 18 Dec 2026 12:30:03 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:30:02 -0800 (PST)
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
Subject: [PATCH net v3 2/9] i40e: free the frame copy when XSK zero-copy
 XDP_TX fails
Date: Fri, 18 Dec 2026 13:29:56 -0700
Message-ID: <20261218202953.3275-13-gsmecher@t0.technology>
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

