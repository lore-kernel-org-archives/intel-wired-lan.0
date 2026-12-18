Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F41606A68D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DSJMVEAz;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=IEk46kjj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0A0A561023;
	Fri, 18 Dec 2026 20:30:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x0-xhr03ic0a; Fri, 18 Dec 2026 20:30:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 705F861007
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797625813;
	b=PIWzQC7ehRUF8QpA2sZG7bqtVWele2zFSv4SRxTt1pRCaZ7ZoXliHiIQDzxjvpTKOXzQ
	 Ktk8kWCPFPJ1GZgkd9E/19YrGxAKdQDAzi+g1ah5F7dzuZy0fjapshRSLhY4B/c6HanUb
	 bG9wY34XGJ08zM6PbCcVQnArYvYpsP1KuN9ZAkzog177nEDfO6W0tHnO14Pv270F5uVfE
	 AdmudtD+IHpfOFa3x9PrHcrs3Y8nyM2dZHYllsKME1jmkkHizZoUQek7PKMtC3KfzWfnj
	 VWmILiEeC2dIoaZ6yvzsg/kAT1S99URheY3NW+iXClkriqEDX8aoUkUjM/LAjqlbLxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797625813;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
	b=ge4hdd9M5zhfR6yysa6l9OkCSXFYx7CuQlV+2MBAYqVeQnSGj6j62mR5o+sZGBnd4Lk/
	 FV5G5wy62K6mm3T90YQYKty/z5XTdf2R5EcIifJ0rAqtWTfPYz6TsQ31QjFNLBanZLJry
	 0txkM6lXLScksO99CMa3D+vbm7vThnJ4i0C7TZmP0rmiVFlqS37CSrFE7W4rk+rvbwYoL
	 uN4hmEBr6WvCwZJ2GwusJHAKOGCnZCz27EU9B66GI0lcicByY4hhrRMD0+IleCG6mEBu6
	 EM4O9Oo+ceGtPax45WhIqCx9QH3+VScdFIorW5tj9n67+ZPiJIrZlmlYOfsXN3ghP1Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797625813;
	bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DSJMVEAzV/RekvG+Dto5V4tc2o9bIeB/VQucukdws1SSLopk43JpzfpQXCRzDoG01
	 3c5h053q4HYnc0CbInRhmLyEONhfv9Rw4D3ll6M6iKYOVXUDw20vzNnF+T4IwpTc2W
	 lVjZ5skhZ601hNkY8afLWPAuWr5YgKG62KBt6FD41ZJ4NO9K8ix7/Q1Nd6/8q8GjYk
	 r2vZO+NEDCBSdk71NbVTR/FFiJxDfUUOnnGmqn3odIsphbCLncLzSEFZegaF9FfEnn
	 XC22te2R6mYHPuZgJgWhsHRfOLlL6RwqloJmwCp5fb436el7GtUQ7ruYH3hV7pyXSL
	 Zte8TnZiDcD8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 705F861007;
	Fri, 18 Dec 2026 20:30:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A5436311
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9709541116
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CizLPAacLGB9 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 20:30:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DEC9140F31
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62c; helo=mail-pl1-x62c.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=IEk46kjj
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com
 [IPv6:2607:f8b0:4864:20::62c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DEC9140F31
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:09 +0000 (UTC)
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so14943925ad.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797625809; x=1798230609; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
 b=IEk46kjjOiLaOjXWQbLA0UU0YEkObvdgDip/aUyDvUo1oxGjhBXiORHf7eei6DAP+x
 p3efp42OYu86DCZeZUUJ5wjIMV8Pitst6krXA10aaotseODiARbzjk5irWJgkC0VP9GS
 qgh947cEulqG5PR0wcUlIE72t2yIHNsrGJl17nnLOKIl5wQx286lJWmBxhBD/Aq+UWw1
 qfC72M6ZxQXf3NRA40W2fzUTUFuJhQvIcO9+gAqXrVRlbtY5gtsBOavKBZZVs33VmnVf
 JuO5eu+tOOPVGlq15amtV/rYNJoa6AHtEjBErTMUWVffaHM/IuRZHpg2oS6srCnxBxxd
 Kqmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625809; x=1798230609;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cv84hkbRu0CPCUNmzbhnfm7lU9GxW8wyQ9JCOSYqCbc=;
 b=SD2kUltgkcoOv7aMvG/mjU0NwsIt81KHT9AcNG/5W5N531AdegQ2NXfW49krgyQ58X
 QWp1n+caxPfIbp9/y5QtC3Vx3EtBpaHXjIFWkzeFhAs68+Qgv2Lf0k8R7UhLRZuELR+v
 nP8YC1oBiegP3lNe43Empq6kSuT0neyVzvhaCw8nj8fBrd4+S/LGahhLzwOp56h80+4q
 +Bh8GiD9qlWgDSXsHQxa/4uCp1ENVTc/6dyh5nBWZS/WhFfzqhbI2pUZSdQ0PHKYdZdS
 bpGmk20/938XgjCLOpM2V+hFY987Gbh++kpE9BmIMmvO7Rz/G15PDUh6shiSvN0RvveD
 ob2g==
X-Forwarded-Encrypted: i=1;
 AL+hErGUV6lMq6I6FJv6TS3NsK1aWYDq21vNdBdv+VG8Fb3zT02I6TejWujQwFy1TLb5pUqhI9kFq3Q+v33tcQxpc+0=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEakBr45jye3utgvBVAvLPdkZj4CJMpgKFDyzQRNcIGekobXFuf
 aoBuWxKA4GfiPIKXdlEqHltOdwmc2iUqubZKIU1lHjMOZV9hfwp9qD+txg4a5g6DihE=
X-Gm-Gg: AZFdTZc1P/oI0nePRJpxEjfMAwKbkDEdfY7R8B0ZtOT2HFrhzZ0LQUoIYRNkRquNhYh
 MezCk9AYALFOfKNH3mp5N7f73keLp+zcp7YzGHNN/V7wDLQ5D4MLdOfctO0vCe69zpmYGM/B9A/
 U1UcL2ydVc8Ea0eiikTvBq293HfWAKca5hosOU64R9AQ/XHYzZSWZ+xnYAyj3l9RVK9nT8r5g+F
 mAXGT05X9KYahiipqtm1P+WvGDSCjWFrGrVwgPsOCgXHORx6eGYa1Fe4fenv8E5m6jLpR6ZjGjU
 HfGL/hFx9ofUYXWSfBUDFG9Dzhe7wvy53sJGnvtLmpbnK5o549O97SPPFUJvZn5Ll7sM1l3+KQn
 hXCt+L4k0SWUFzL06o0iLMfuVwhMXRly1J8hoHCsqnkoH0/ovkKKUnPiiZbplTWaf2BKULgwb9m
 WJEXWJCGH+R/18gbNDJFPxPs+0wV8uARep8rbl4lQepqkAlshUxy7yUH25HKzAVhL952xkw50T6
 UUHY/pTjpERAbvITCTqbLM0JuyDeyVu4qyinFtJ6f7kqTCtNOtFz609wnys3r4/9Ttf4fRtGC1v
 zZqsf5eqdmiHIdi4sF55Oh9VZ7cIzCTWzFaxzFgAqDx/FFHJf5i0hw3NgruiboHjVOOjR8skLPS
 1sUVeQRAyaJSo+w==
X-Received: by 2002:a17:903:1a83:b0:2f4:992b:dbcf with SMTP id
 d9443c01a7336-2f5492754c8mr57402905ad.52.1797625808991; 
 Fri, 18 Dec 2026 12:30:08 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:30:08 -0800 (PST)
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
Subject: [PATCH net v3 7/9] tsnep: free the frame copy when XSK zero-copy
 XDP_TX fails
Date: Fri, 18 Dec 2026 13:30:01 -0700
Message-ID: <20261218202953.3275-18-gsmecher@t0.technology>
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

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If tsnep_xdp_xmit_frame_ring() then fails,
the copy is leaked. Free it.

Compile-tested only.

Fixes: 3fc2333933fd ("tsnep: Add XDP socket zero-copy RX support")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/engleder/tsnep_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/engleder/tsnep_main.c b/drivers/net/ethernet/engleder/tsnep_main.c
index 5db04e209dc67..d25e6d7cd1ee5 100644
--- a/drivers/net/ethernet/engleder/tsnep_main.c
+++ b/drivers/net/ethernet/engleder/tsnep_main.c
@@ -755,6 +755,10 @@ static bool tsnep_xdp_xmit_back(struct tsnep_adapter *adapter,
 
 	__netif_tx_unlock(tx_nq);
 
+	/* With zero-copy, xdpf is a copy: free it */
+	if (!xmit && zc)
+		xdp_return_frame(xdpf);
+
 	return xmit;
 }
 
-- 
2.47.3

