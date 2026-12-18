Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA04F606A336
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ySz+cUUF;
	dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=huhJ3lIg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8D0F18248C;
	Fri, 18 Dec 2026 20:30:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TSVbhft1q546; Fri, 18 Dec 2026 20:30:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 034C38248F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797625806;
	b=kKm4mJVrOJkyXhtMnTuwtxRG+3DSVWGJ9X50pE5uHesBhXQwA8QbyXAZgkzQtcGVAksW
	 UAcad7XNe09cN0zztIAx9wAYapI/UnfWP8Kkg+8uBq/i4R5NSc601Khq2qMf1103qHOwt
	 8maIOgPqo3nyJi5EeVLP0ZEbXcoW1VUFhSBcqrCQnT8WhpSJi0c+yaimVheeZ7qKOAJYV
	 N4uwbV2ufsB2NNngEGZOQ58tv+7CinZ2ZJ3tqX3BTZwtaYoITSsW+zjuUd3PP9Nf6GMMa
	 ZjKB6RYX/i0mRxviLJNZx90KtOuvby+PyisotAH1CaEImZGUliH5Xy3yrhDmah1azFQ==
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
	bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
	b=Li/7F2oxvDmmwtDu/+55NhhEqKnHIyLArHEy8++Ncqo+VkdWo0lSx330T3oLLYF40/Hg
	 y2NmV64KDhJ6qHU2WKr4tr0IPdmUX63hbzBkAKsacZBLhH5UEW9P+/mRqmzAI13FxXtR3
	 RLNYMoBFnx0TuaEOUTsgRRDuHd0i4b7JTQ1pt7kc/ufSXJySlu8IxMonGp4J4TWXVzDbY
	 ltjAzKikFgV+zkjLE0iiINk4/KLdMgaSuCt6r/BmaNudmdPUWEAdczBdu/gHwDWXlRwwB
	 9hr5Gzx9qHclRbUv3tI+g4a2vrz3uhx6t2zRQe0laRDQmedPhaqw9H/X/4w5ZXGXdow==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=t0.technology;
	dkim=pass header.d=t0.technology header.i=@t0.technology header.a=rsa-sha256 header.s=google header.b=huhJ3lIg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797625806;
	bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ySz+cUUFEQ5jxedarHzIy72Yf0U7XwulYDNZqSPJm5YawDL+Wqq/3RwtE7pXw/9co
	 CRh54drYo0jSyxQCZDJQWrQ9932gMW0N6z7ZyBUF0QSjv3ErLh+qteH0UhYR0semmg
	 nLo4/DFpP8kj11rLvoCRW2At5yAb2Rb3iYqxxHIPPxEQsvFh7de01T3uyhlmv6nvx7
	 GPa/TrvFAoZx/JD7k3O/dT6XZUSRhoQqGT0/XyclIfzyBpi7N9KoYcvEntijNgMkO4
	 wY90aOm1px9KjAskZ79qMWqsmPftoyMWYmgGHdQr5m1mHPe7hCeSXXwu1yGSOESjsC
	 fZSTyOIqp2dYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 034C38248F;
	Fri, 18 Dec 2026 20:30:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F9A5311
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 314928248F
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XP9E5uoMYcmA for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 20:30:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 96E818248C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::634"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::634; helo=mail-pl1-x634.google.com;
 envelope-from=gsmecher@t0.technology; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=t0.technology
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=t0.technology header.i=@t0.technology
 header.a=rsa-sha256 header.s=google header.b=huhJ3lIg
Received: from mail-pl1-x634.google.com (mail-pl1-x634.google.com
 [IPv6:2607:f8b0:4864:20::634])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 96E818248C
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 20:30:02 +0000 (UTC)
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f3f8e00920so5564955ad.1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 12:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=t0.technology; s=google; t=1797625801; x=1798230601; darn=lists.osuosl.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
 b=huhJ3lIgTMabqrEwT4PdRsQ2FO+NVgiDgcCcpfqq+rEl1TDVkW3fAz5ruWTqX2BHq5
 dTlCADm1vCb+qAIWkvCNBFUwjqwdC3oGoWaD+1Tmc89a0NEIXq+9OY1h74tC6NPy8tne
 bmkHdN5E7na45EhPKyikxm9XrEuiHy7gGDMZkhisuzICDw939ouf15udMuelil3iONhl
 BQjrQoI5bW6ZrOh5XpNfnfKPQnaDbh73iUfowmkw6Yf2kM5IyxZoTzWzUKnMpq15Efz1
 Cs8PvMi7R3MLwuNxUkttH7SqF+0wErP0iBSB0VnbTfUXltBGqHfn8dqdKi8qDmf9tOQs
 8NXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625801; x=1798230601;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nocrqVhmBJW4oU2KhVTW+9noHKuJ6QWe80pbstlo/Hc=;
 b=1kmDT1WSUcBHTiyOSCDzMLGp+Ru+eFv/1h6nwz4hIglBw7WRXufoGxYSgPFcuksrP3
 hqs1uHDcUyQi5VkhgdwkjyjFtq86pM+JT5/V6J7JRQaK6wyLKOjg7kdXUZi00GHTqtWF
 0vC4Ga+5v8lNiwsK0Fb165Es8Pkbolahmgwxk3JvhFq3d19ewSY4SqEfRsSsvekdoXNv
 CgEbcTBD3NujlHlN5j0FgtVyd+IQzKZ1TCR8Y/19oblAJzhVqc9Jrrsj1XNu+oOpQ0sV
 H4irfZWwRY5Q31YPYfqiUw0ViuTxd+5PD3mF/Wjyqhe1V3kJweAEMJ+G74B+xZVtr9ui
 aJkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHRiGNaEyGI0ysCoxt8pY0l4qKbJnfo+MAZ7ufmbvRcuqFjilbIFiGQBZvyaaDVt0W7CZxZFiPfWXD99Q5Ww6I=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGvdmBx39b6n7amsn6ZFVq8k1czAoTrfrsf84ceEyluphcJQSwR
 CgLFICrfrLBoZe5cEfoCG4n8d9w+ZDwi20AJ92tnIsJ4uI+CwADFP9IwslSwjEY3fQs=
X-Gm-Gg: AZFdTZfMQ5GCfvmOrHqiNb46brCjYURJpGQXlxtStz23uka/qNH+52J8AYGh94rMoTo
 NUz9lGWQlCNL9P86V1exZFfb2Y/JfTryZect0suMJImhWxD9eWiSVC9JnhPM15HImJFCXpgg/Ww
 YTE2CAJd1Tnc6q/yG7+nsv4tCI8wTF+IgfgnLst+lajYN6yGNlYlni7gKF0Seo5iiyR5kLqZPmw
 3gVAwsMG770OdV2rJXY+vu5aNQTTG5cyMoe6I7o4yoqniqgVcAK7t4TOKBCBgwKMR+LsIF90Dy1
 7sUPqow7nr7v4Fk0Y3APhEgcX2GC2gD4bmEzHEZ0N3jHLJeiIFHn1E5EF9Q/5abdR0apQQuk1TX
 6c90w2OqDm0be2PwnFkFJLgY+sPzTXdfg/zvd2aXqEEZem20KC2iV9zq7up3OPlBeiULxyfeXud
 qPCvGoA5v1O+XAbJF+NOlzK2sjak2oK6a56O5DQ+d2/nf9Xkf77htyoyEnSTMDYkJQ/lkZPOt0T
 YrdMQTN9lO/HuKgsJLgrSm8SnxTbsVLSFxEEcdk3fSmssw8keMGzPOLxxKot6MtXnXV92XUVJ9V
 +cG7+tA4LHqbBZkzrzkzZJV8yYSnqwEZeQ34j6OHnRU1z67DP+7pU4qoxpYH3/QNgR5Qdga8UKw
 cW63IFfXZmSPzsg==
X-Received: by 2002:a17:903:354b:b0:2f0:d40a:cc21 with SMTP id
 d9443c01a7336-2f5808abfefmr6662225ad.22.1797625801513; 
 Fri, 18 Dec 2026 12:30:01 -0800 (PST)
Received: from spillway.. (d75-157-214-184.bchsia.telus.net. [75.157.214.184])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f56332eeedsm28897025ad.22.2026.12.18.12.30.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:30:01 -0800 (PST)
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
Subject: [PATCH net v3 1/9] i40e: fix double free when mapping an XDP frame
 fails
Date: Fri, 18 Dec 2026 13:29:55 -0700
Message-ID: <20261218202953.3275-12-gsmecher@t0.technology>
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

