Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA28606A332
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 18:43:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qtKJze1P;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=iFlTmwvQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F64260F88;
	Thu, 17 Dec 2026 18:43:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TLjUip1T1_WD; Thu, 17 Dec 2026 18:43:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A879160F8B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533028;
	b=leHtR14h75nReU/ykSJm1KJBqfJLlXlOEpcfy5A6s/6oTcSUjchN7ObBPaLyF03VmMhD
	 39UIz7BXLfFo3GJUxOHWkI+reSb5BVNrMvuOkbA2QrLfmzV3tH66+U7uBCjy4vdi0I5dx
	 ylTbkJyeGpvKMkhu737POh2a7btY0VtWPT8ZUBsPFPcZBpjKyWkekwFHsNX1yR2EgnXTr
	 Ddm2WPWJSUeJdLD6el5V0Vb9PZ4K9B2tw1gmquNG4ffXt503rNqcZEa8cmcwbAt4gNCvo
	 8KNlZMjvqIxWbqqM+9PxkTLKUP0FPNAf85ov/E0xBVEhoTM3Hcutw8X4tV47UBiGFbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533028;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=;
	b=YfMRJ0+Ndf+fVmnP1okWJos4ABXIrbPOlZQ9WMxDrBxrrBunCdZ7WFIP9NKDmGpsx6qh
	 9NnGrEsQ4gHvRzz59IZGAVf+1bSVocJ412MxzW+SBxjTCi9E/piJzeNaup5FQ3b4dJlRz
	 ylV7OYVFu8JsBPeu5S8fr3UGhjcRWvIgsK2oF3OUt4/Ni9ZrhJQeJQQfLAVMNg5LHtZKe
	 2X+8FVKbmCafcl38Fs6UjF7M40cVrbbZsErWAS08ATe0NeBv9tOOBchOFLX3dfZvqnmsz
	 aWTJIwDz+NEUJuKuyMDDDjyub2NIYhsERKQA8aZLp0uRRBu9Ya4Sxh/dj97gkgALoCA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797533028;
	bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qtKJze1PzNdDGMGhlMcXVOZjipjmUVABYv1CwZTS+mR3IxHz2DwOPG4NeEQ5LoTrE
	 vlK/WsK82N3QMGsaEeyczKesspt4zh+mvBTljpo/56Q7CAvzFnGJh1fa1N4CcWcT9s
	 GqxRQqBuuBa5dtJ4K/95D6C/43Uj3DPyAxem1hz8LYmVGzWLVzMZZF58dBh2+aLlOh
	 xzURuOe44DO1sZZYZ7OnTto1+R0RwHX/QwJTgN94lMGGSUSe0ik3MzN0p/dd5Zgx2E
	 TV9jPvduThGaiH5i1I5YCkVhKvdWyOVEWsICOhPcALFyCPWZcnaVYmgQ7mlCP90jFP
	 b7HGlt5WpkOIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A879160F8B;
	Thu, 17 Dec 2026 18:43:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4CFA0F3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3324F400B8
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a09LO492lk-A for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 18:43:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 86F8840060
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::532"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::532; helo=mail-pg1-x532.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=iFlTmwvQ
Received: from mail-pg1-x532.google.com (mail-pg1-x532.google.com
 [IPv6:2607:f8b0:4864:20::532])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 86F8840060
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 18:43:45 +0000 (UTC)
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-ce1a8387e58so1010629a12.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797533024; x=1798137824; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=;
 b=iFlTmwvQHQq+XrzVrcY99r+5UE6ooqReD14jgewhh8yJAu+94MhyO9kS1GBa7by2YP
 gwfsNeKtZNBUYB7AAlnfd0cIFYwUZFY2pcJArODQHuM7BW0XHrNmlidnSVLo/N6wTgIj
 1hCFXWDBkS67TshkljBZnOdKVQe8Ms9vg/NnXoiR2+/slU57sdHQwIk4Wx6N8SRGG5YS
 Or8KGK+PRtMMDWu1mM1x6Ew7YFyEBvZ2nL9r1nFAYMpI4s8HbAlckU3UT702tfnLaxIC
 bEKIzfzQeI8t92B2ffLgSrkVuW1G84hvc35oOghX2ol6nhVbEirQ3heK/vBFwaGfXtaY
 gkDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797533024; x=1798137824;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3tkK6Qe7FqptZcC5UwuOSahFFw96WfU5Nq8tpTFKugQ=;
 b=Bf+PyP8+J7HqjUZvXvUTgp1UmrKdaq+gcHaRxvKL9yQC7ppNzc37d+8tcpbEqtCXEZ
 hcDWJuhk0p5ah5BxPwAGMrOLYPe8POO/BkMhvKi5vMGcrIGpVDSGG9AqI7MBux9a3iy5
 Nk6tJLVbaeHclNxTPk+CMEPEToq7vruMnpT4Vn9oTX8z6Smzu1BN9xdIemS9YhJh97gZ
 WAlYW6MiFvGI1mExdNDTisZeOsYpvRViG4GDMIUtctBfHgILNIIwogH2ctf1DN+/qW3l
 orlrj9BLW3MupetWrH2Q6iDDR2CDtG1Xc4QgKqz3Me9+l84IU+7XzKccZpBN/bW8rswH
 DcpA==
X-Forwarded-Encrypted: i=1;
 AL+hErFcF/l/9SpsUgsVql+R1GczBNusd+sMl/+XreWOIwxnirm8uzHak4A4x25LJerIXgNvJV7Z1BDgbqSD0DZNsXM=@lists.osuosl.org
X-Gm-Message-State: AB4q+uESoG9hO4v9L8HnJKzwtaH/pe87z0cln2hEV/NYVakpvJumfrrl
 fiI8pqw2kiEFtlLzmRiYHq+Gp6e1afhbpqKNZmhD4UJ7zbVHoNz5u1koLusujqyhApk=
X-Gm-Gg: AZFdTZcfZLHIg/cn+mO78H6aexwdeTd4OOson8akdQhMHhnjYRKojZZ43/PZlgXIx3w
 2HBvIkErfP1+zNU2sNNc4zj8iSxxlCVkRnFaAy3nCgjLH3R1TiQd/beK9iJWrLPtYhUF0To7QJo
 TLezMe9g/OpCzaPTkdDbuokAEjUJMJlDNnNby0qgpXvZGEBxWjhnVTfsV9v8usRpVsoJWroSrKA
 wVDVCisVpI5+RwyaKAuqqCD0lhE6ZDzeTaqUxhAw6CffbgjiAg57bctmTzGO9G6+oMyyIz3nDCH
 S7JpdsU4nBVByzR4WIl2+wN5dgWj8Z2juPpZ2eUY+TpDo8ISKNZ6LpcFy+mg3NNik6XVDCwL4ge
 BGoYb8araARyBI5THuJnOfSHP7fm+nivnU/nBCGvdWg/04w3zVCRqP5BUtjUb/47QXRI6V6x+3C
 K3PV38QC/WuRfpyOLGszovzQbp7RYcVhJUaftwLT48Z1sKp9Sj8m9FwADHVgDFQx9Xk9dxfoty0
 YPLRV/ynJBft2XwvB7+DWv9XfDO7r33Lp4WIkdQqYUj1SLbz8A4DObNG+1g8zRf1cAw857M3I9x
 G6cvjnxscVrcs2yAz7jCNwV8rrlY88ZJVuDK/SvhDTYy2i4N0kVpb+SxttSJ9bC0Avb7+j65m2q
 82qIq2ha1aBA=
X-Received: by 2002:a17:90b:278f:b0:3b9:5c8d:25a8 with SMTP id
 98e67ed59e1d1-3b96ff96affmr1863554a91.30.1797533024504; 
 Thu, 17 Dec 2026 10:43:44 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934bbc45csm17817580a91.13.2026.12.17.10.43.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 10:43:44 -0800 (PST)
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
Subject: [PATCH net v2 4/9] ixgbe: free the frame copy when XSK zero-copy
 XDP_TX fails
Date: Thu, 17 Dec 2026 11:43:21 -0700
Message-ID: <20261217184316.28888-15-gsmecher@t0.technology>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xdp_convert_buff_to_frame() copies an XSK zero-copy buff into a new page
and releases the original. If ixgbe_xmit_xdp_ring() then fails, the copy
is leaked. Free it.

Tested on 82599 (X520) by overrunning the Tx ring through a loopback
plug: each failed XDP_TX leaked a page before, and none do now.

Fixes: d0bcacd0a130 ("ixgbe: add AF_XDP zero-copy Rx support")
Cc: stable@vger.kernel.org
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 0d56466956c1..37ca74862331 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -131,8 +131,10 @@ static int ixgbe_run_xdp_zc(struct ixgbe_adapter *adapter,
 		result = ixgbe_xmit_xdp_ring(ring, xdpf);
 		if (static_branch_unlikely(&ixgbe_xdp_locking_key))
 			spin_unlock(&ring->tx_lock);
-		if (result == IXGBE_XDP_CONSUMED)
+		if (result == IXGBE_XDP_CONSUMED) {
+			xdp_return_frame(xdpf);
 			goto out_failure;
+		}
 		break;
 	case XDP_DROP:
 		result = IXGBE_XDP_CONSUMED;
-- 
2.47.3

