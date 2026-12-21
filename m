Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FBA60839C3
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 18:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=URXcrdP2;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=EnQMonW8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5581B4048D;
	Mon, 21 Dec 2026 18:39:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sdiUx10X3aDR; Mon, 21 Dec 2026 18:39:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 508F2403B5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797878389;
	b=eiuqafC+J9a/c3DdAo1dEvLhDVIIlQAuN1sVCivSetyvFHMCqmK5TWvZAFZygfNsFmiy
	 2Diu8oVLd+2D9sM0iwPlOJ8SC8f5BYZas6nGhCK3YgIDwrc/QBHACj/X5QJug2P+xoDEf
	 P2MGCKgCp24+gDaSrdiluvGOWrpv2/7S+3YIXPSJctUoag/oFfI3+EQautqWFAnFMwFcj
	 Ho54VxXf+nLIzrBZAhIjPDDpnulG5MquXc2YEU9IoiuecAR+uXpm7AlzFl/RzXfyV0NXB
	 /B//mzKdWzu8jBuNAF7YxMF8FacYZpMVyYbiuQ0wne/k2h55exlQpuftvl516zDJSgA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797878389;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
	b=dL068mRPt12nc0Z28REs+yMhNUwcVNqeZh5ExiVqMEeBkjnJElnz4T2MuSpduoRyN1Jr
	 X4Twbg4H48YcSM2tbU8YEg8FQV8PxJs8jRdRgivOJBUdE5cojLb509XwDZsb/2n066mta
	 abNELHpNyjhJn1N5IHMjbbowQUCqFsE4LkoJSug/XSAeRoLaKHLDXHr3twKE0xmh4pzs2
	 uBis11PhGDfFCGfps7+6jFFmrcpoLoHVOX58tfZWqazMndu0T2afjUuvwedC16/6ANKPY
	 ENBmfN01XD3tgFvMXrcVThJDByTh5rpaJMPcF9/WeA/7xqxLMw/nwkrAx3xcBzNNJ0g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797878389;
	bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=URXcrdP2MwkjfRcjZnYCg2Pkmj357fqYh/1YoESJ3TKYG9k85ISZEiyYOSt71VTcx
	 U7j+naA5Tbbo6TYAct8m33UPw/LE2N3izqM4SJiqFDojEnTJ+zcrXpTZoYQKR6QEbD
	 Tg/bHrPuXp2M2uc8RjmAZQ/Fa0poVTVd0NfgsWuMLka9uqAbXdO+3qel1Mngb+BAsp
	 VLmGe20EZ7wfZA+1yPZwL8ooxOweZs2dRhT6eMa4OQVuCGWYyJtkND6zyjl5HWg5QG
	 juUXLc9d2Wu/sJeph7wIBgRBq4KP8bvNgqqbTPDEXKDWV0FReZOkxtdzkdu4NrNvOL
	 3OFx+lXsCU9lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 508F2403B5;
	Mon, 21 Dec 2026 18:39:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C16EC6C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A69EE40150
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id srJ9XBzmZwfk for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 18:39:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DDFC94008E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52e; helo=mail-pg1-x52e.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=EnQMonW8
Received: from mail-pg1-x52e.google.com (mail-pg1-x52e.google.com
 [IPv6:2607:f8b0:4864:20::52e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DDFC94008E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:39:46 +0000 (UTC)
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-ce1b586179dso285545a12.1
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 10:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797878386; x=1798483186; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
 b=EnQMonW8YCxVZWvFP2CtSAhJJCPfv747bQQY4X4H2GAw7CXbwdSP9VN0g79/FMd9s2
 QZxZ31Qk4wlFNDfT++SnLryarEw9Usr4G+psAhtvSyXldGP2R3rcrxVY/zC+JIjbOAhA
 6yeslIxWaJ+eOHbS79CnIAjkFdWiCGMn9Z0GJE0MSuqomq6mNhsSyQIHH/S3rN2130S+
 Fpo8rDzHu3MyxccJBvjU1KecHL/2f0qNby3lpOKnDoM3tt8tyWODliuWVT0FvBRosN/B
 oDgDZUkQm6tI9au/AqTDR9iS1+yLD6bfFqEaRuoooUQ8lLfQ1Gj0kSmqc3HeFJDImOpi
 xtIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797878386; x=1798483186;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
 b=VLxnkULHNCNDUHpGDFWVB1EcWJUNxl9e8lnXc4v551rpq8wmiwlN4jcljTrRknN24j
 vr1Udx+9cepMKw3SUyekah4ziKpEDJnLV7SbLThBSBS7RcmepYtsbdIli12NF3rZcYG7
 qe/0+Jel7f1T1pHlGjmFxQTE3MinbiSFQRsmjcIXDabGx237nUUesXVUPYWIlBNL8fyw
 M3SdMnapdNyhoj33kqsal1KBDBWc0oT2QkozSFfV2ATPGIafmmKnjYy1qr6aag01fdvb
 TfIc0sqBI6hiJMSwkf4nyROnu7fCOSjz3sw3R9YAE1PHp6hRNWDzx8iDXn/aoLz/Ge64
 glsg==
X-Forwarded-Encrypted: i=1;
 AL+hErHQgjtJqLx7eNBVxdgF/h+UlpUKhLHqCV3S/bARsfDLHlsh4HkDXBWUuj6sA58ffRgTu7jlhvZ8xerbmfBVPvU=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGT7A2yAd1YuI04ptM0aqHmQEUuujnqpmn2MZIHu5uiXlmtbYGl
 zvTK6Mfk5f/n23m3lop0pB1+WLHMo321TImGHtKTRGI5XweSHg2TxHzg9a4UY514yVk=
X-Gm-Gg: AZFdTZf1oU4GwF7PezUGXHvIqBWybF9FR9oDfqUl8c85wRSwBa5cc8WGnwqZoMvvFCW
 ZN3vfewYyL+GoJwl5hTQkB9UUREbRBP9uiJlnUOeInozXwaEfZ56zE1EBtZHUiC0fpp9ny3VAWq
 3wJqJLi4zwsrXYTQzQFq5tbocmaz/s1Gg/ToRZbWfe6IoMkdSqPRlR5GYIbSBjuAkGBZVa5Fc4G
 T8S/Xnkiefuk/fniElT5f9guaInwS3KxkA3f7I9X5qgW1gMRwJvaigc3FU0mP6+N+FCxiYDfll/
 VNaH83KYmUP5jdCi5Dc40eXCoSGDPaOdadOXKbWuUBRy8UyvA891tcWs+LtK7tMZDt4g3z/3Ya0
 IImQZKcEQL7ZAShXrGm+y/1jWuqVkHtq/t4k1GGkZmzj4SAgBuPhwcWZ3D0Vhq/dBbMfqS/BuBH
 kQvAmEhRRQ2aMSW6WB4h0KDqhYZo/4cGKmWSITlmkpPT7T1Krb1sfoxcLLjM75N0YEp7Q/bcxKD
 YJSkx7AN671Jxgschf4uW1fYu5Xbk/zYJphBLECpOc5tnOgpwyavip0VlqwhUAWoDQebLfQ7OYU
 93EppcO21qUFEhn8tKwvvaKlQnKZ0oodAeT9PNSrlZkpwxtCUdfEp3uMKV57C6MR5gpOGPNscG6
 A76+/91FMEVzZOYRxcuY2hRPLidx2uLl5VWr6
X-Received: by 2002:a17:90b:4b0d:b0:3bb:7b85:218c with SMTP id
 98e67ed59e1d1-3bbada38c9cmr590797a91.21.1797878385724; 
 Mon, 21 Dec 2026 10:39:45 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24626d04dsm6314713b3a.37.2026.12.21.10.39.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 10:39:45 -0800 (PST)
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
Subject: [PATCH net v4 1/9] i40e: fix double free when mapping an XDP frame
 fails
Date: Mon, 21 Dec 2026 11:39:29 -0700
Message-ID: <20261221183927.15351-12-gsmecher@t0.technology>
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

If DMA mapping fails, i40e_xmit_xdp_ring() leaves tx_head->xdpf set, but
the caller frees the frame. It is freed again when the ring is cleaned,
or when AF_XDP Tx reuses the slot. Clear the pointer.

Compile-tested only.

Fixes: fe63ec97e394 ("i40e: add xdp frags support to ndo_xdp_xmit")
Cc: stable@vger.kernel.org
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Graeme Smecher <gsmecher@t0.technology>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b0..ce56fb32bcb9e 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -3858,6 +3858,8 @@ static int i40e_xmit_xdp_ring(struct xdp_frame *xdpf,
 		index--;
 	}
 
+	tx_head->xdpf = NULL;
+
 	return I40E_XDP_CONSUMED;
 }
 
-- 
2.47.3

