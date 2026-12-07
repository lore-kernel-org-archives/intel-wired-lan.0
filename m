Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6472606A324
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 02:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gAp4sl+5;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kJFVvCSv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F6F8805F5;
	Mon,  7 Dec 2026 02:52:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n8xHRL36rI81; Mon,  7 Dec 2026 02:52:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE95E8060C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796611977;
	b=PdG5gA9Beb/tmV3z3CSDn4TGWDPFQFZTaGRfwKyt3xDTiFspZx6MLtz0wx45GThU8Ndp
	 EkA5JrZ8HCYPE9r/vn/mKfIi/XHuAcsjyN4d/iHvd/tAWs5yhx2Xg1OuJ1Gk77P6Eqbys
	 Aq2YHorGcVHbJcAuZWBEaJ4YaCAfZA+IKyTvLOygxw0DYOoGa63U1k3/yDouEiOz6KASH
	 8WPxCbQA5RVXjMIJeg1n44PhfSvd2kb17YeczLD8MVz06+/TVI3+TJlvedX1+qyOjSL/X
	 mA83ymBvQLcC14Gwl3CC+QDTbtlGMWRorN98bZ0Z5P0FY14/9Vhzhz+DT4isBfdvyEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796611977;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=UWz+eWT4TUJpX1HTEDGaCFi6VOB7FCg7u23OUsNmw5c=;
	b=Wq4jyrqRwyvh7UVYZCNE5mQIwYXl6enTiV9RYW26bSRng6KOPfbsRajvzk9Qr1k7+iDs
	 ToSeWvDmrziyI7zkph4l8/cgJ1ZF6JrjzOVQzP/XDDOeyGtgTd5P9xBVMJOTLLSncVz2o
	 S0hCUm6pJBm7LDVQnmjP/gkqRg3zGUyF94U3hCINGNrXMSSmAIcSsPzgGz3xcxpLdpZ3/
	 VJp3574wQBjFtGrGO/1AlwGMRd4mY+tgszfuqUMnEfZZJNYA1SzORnikLw2EKwxwACNuk
	 OcZFQcOtjogK3fOUiJMUsN7Iqf/FJ5NxX0nLwl3GZTa1lvTzN5xY3H3JampyHUDFAGg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796611977;
	bh=UWz+eWT4TUJpX1HTEDGaCFi6VOB7FCg7u23OUsNmw5c=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gAp4sl+5N1K7qTTg9niUumSEVYBv+a4Zk5lYg7IKtgPLxX1lKzlDz60QutB+Ke44O
	 MoT5ViVtOkYCxyd3OjDYuULkFRzsZNwZketEGK3nLsoPEYIVJ5rU9anJwPrye2u2fY
	 qE0Yg+kHqjaWzAatscnp83k18iapB1Hx5CCy5ZcrHQoeMzsAS7sUuYKXH8GAmQ+mrJ
	 CB+vb8KY4UuDCUoro7FtY6gT8t8Qhd/UysV98DAHeaBkwHccUKMChncFnyOm74bXNF
	 I/s+S3o0g/dzJM1MCQdV3Z8apReTyg5iMBuATnFUifh0IwOfbKUpGQPLAdrGJxZQtU
	 hHDLzObD2l+ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE95E8060C;
	Mon,  7 Dec 2026 02:52:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DB637325
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 02:52:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CD6404067D
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 02:52:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2ou8W20eUjag for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 02:52:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 43E2940613
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::645"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::645; helo=mail-pl1-x645.google.com;
 envelope-from=3hh8wawykd30lvojzvhpphmf.dpnjoufm-xjsfe-mbomjtut.ptvptm.psh@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=kJFVvCSv
Received: from mail-pl1-x645.google.com (mail-pl1-x645.google.com
 [IPv6:2607:f8b0:4864:20::645])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 43E2940613
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 02:52:54 +0000 (UTC)
Received: by mail-pl1-x645.google.com with SMTP id
 d9443c01a7336-2f033dc37cfso28446195ad.0
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 18:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796611974; x=1797216774; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UWz+eWT4TUJpX1HTEDGaCFi6VOB7FCg7u23OUsNmw5c=;
 b=kJFVvCSvQOgLLYlSwvi7LuTnZWN6723Ql8k/glq+tv5V+1pB+udEgSi/b99OIaWNKL
 doJLgcI2MKcOhu2Rr88m/GMnE/jJ5UFZf62RGS/owEZK5ecE6lNFvnTCpxz0lCSAWoeD
 OCaKY7K22H3MZwj7qxE9GZvQ37M8FK8cdhMaiHlfShGnaVN55TVidwNjG324qQOHDoP3
 E76hGd5rpHiig+bSjYBBlH8euisUdTKC2as1wH0XIXqBeH7MMBCwNmjnzSiC5rs385Uy
 ULrYJv6jLPsPJKF2aUvW/+oZq7uXDjDbf7ZriuO+yceVVgcWQ7T9CYS5cfwPwF6Zhx5a
 KOWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796611974; x=1797216774;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UWz+eWT4TUJpX1HTEDGaCFi6VOB7FCg7u23OUsNmw5c=;
 b=YJ6uGoOhvpKn93wg4mmM31ZgHtBZsdpbQV1DB7nCsU32K7IIJp6R2F9aog/YTmnocH
 4zRtv/9USV4ATUdwQIvZpOjuwaqAp52J55/g2g3hxmT3umAxWAGwbhfqFa8DsOdLHel0
 7tw/t2rAGDTJTuf4jMs19dAw0W+XDtndoj8mclog2IyL0hwnkxsCq6SsnXHKzvN55iEc
 J9/TymVMVI7SZ1GOEqUkSFh7zZ3Cu84jMvMYPsNib/1ukfTAFfntPr6iujAvnD24VX2+
 Spbq3CTW1seGzjv5B5A9eI732LJwmG2LsSBb9YghOZr3b5+2EU9LLjeRzluMmDAATksp
 ty4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH3qkq0SL0IFwEruRf/FZP8BkY3UQrJytZV1cGGdcVPikjRS/u48bQCuy7fmFd3ICf9ML668zX5jTgY4FZIxEw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFMIbYOAW7IhI55Wt5G6zMMpBezejizjrPAh2/bZAb6mlw4yxU6
 06RbnQMbm7RhZd69dSk9H3dzCR+ULeAaPm7/cltxbp/1U9aDLRiOIVMndCo5jx2NpZeKWGk54D2
 bxRQZqg==
X-Received: from pfhh20.prod.google.com ([2002:a05:6a00:2314:b0:8a0:7e84:9992])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:cece:b0:2ed:379:1592
 with SMTP id d9443c01a7336-2f1ba1a1933mr96903965ad.26.1796611974121; Sun, 06
 Dec 2026 18:52:54 -0800 (PST)
Date: Mon,  7 Dec 2026 11:52:37 +0900
In-Reply-To: <20261207025251.1774574-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207025251.1774574-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207025251.1774574-2-kuniyu@google.com>
Subject: [PATCH v2 iwl-net 1/2] idpf: Avoid double recycle on empty packet in
 idpf_rx_hsplit_wa().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Madhu Chittim <madhu.chittim@intel.com>,
 Phani Burra <phani.r.burra@intel.com>, 
 Sridhar Samudrala <sridhar.samudrala@intel.com>,
 Brian Vazquez <brianvv@google.com>, 
 David Decotigny <decot@google.com>, Li Li <boolli@google.com>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>,
 intel-wired-lan@lists.osuosl.org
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
X-Spam-Status: No, score=-26.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When header split fails to separate the header (!hdr_len) and pkt_len
is 0, idpf_rx_splitq_clean() calls idpf_rx_hsplit_wa() with pkt_len == 0.

idpf_rx_hsplit_wa() invokes libeth_rx_sync_for_cpu(buf, 0), which
immediately recycles the payload netmem.  Execution then continues
to the payload label, where libeth_xdp_process_buff(xdp, rx_buf, 0)
calls libeth_rx_sync_for_cpu() and recycles the same netmem a
second time.

Let's skip the header buffer overflow path when pkt_len is 0
so empty descriptors are handled once by libeth_xdp_process_buff().

Fixes: 90912f9f4f2d ("idpf: convert header split mode to libeth + napi_build_skb()")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
v2: Avoid incrementing hsplit_buf_ovf when pkt_len is 0
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index e3a68b4e97d5..615e342a207e 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -3698,7 +3698,7 @@ static int idpf_rx_splitq_clean(struct idpf_rx_queue *rxq, int budget)
 
 		hdr = &rx_bufq->hdr_buf[buf_id];
 
-		if (unlikely(!hdr_len && !xdp->data)) {
+		if (unlikely(!hdr_len && pkt_len && !xdp->data)) {
 			hdr_len = idpf_rx_hsplit_wa(hdr, rx_buf, pkt_len);
 			/* If failed, drop both buffers by setting len to 0 */
 			pkt_len -= hdr_len ? : pkt_len;
-- 
2.56.1.915.g69d5ec7298-goog

