Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D264606A322
	for <intel-wired-lan@archiver.kernel.org>; Sat,  5 Dec 2026 12:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8N7h0KLr;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hbMJRm12
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E81916065A;
	Sat,  5 Dec 2026 12:43:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R1cXLDb6cq7k; Sat,  5 Dec 2026 12:43:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6C97960640
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796474604;
	b=AAbl6E8P8oG3xl6pzYMsMlntLijbb4iEtDFUz5lUr2LBYgUVuoyQ7HN7Oh8fuBxLGVo2
	 pmRFioTFVw8Lvwsos8kcQxIA8t2rompGCs3iqtkjBYlg6k3g6wt3wqijianp71bbksVW7
	 fvh9GGUVz1oWufGQDKQ6v3+sQGDBrL0ZPofXjZt71NsnD8vw+EP4h1hyYgA+4N9vEC7AJ
	 AruMuMhoNXUOuoxKvHPqRchE90KzGLt0wDQqlKf7xoDmrGd1Eaij1+SsCwRIcGvnQB40/
	 oxmx2Cs3U1N6MyFIXMVhFe20yt2N0CvoaON7GtZSmXGislTXvx/OJK2faxvvbwCTxBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796474604;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DSvT5Kl+zO59WH56y4zB0IpmbZG9gHBVD8HIYB/mWSY=;
	b=mjFerwnVTAEKsy6gZ34E8H5/dtfI0g4RgbsVHaQ+qWy0GIIZ5wEIyJbIxNPAIQ3pBMTu
	 1DaZSFwLvyfzsyUdgOsboNn6XVNKKTHueVTgFXeGxVaKJ4Sz0aaP2MU+UJdOf/3FlCQ7j
	 4suHaRY5FQkVtc/lWTkZPq6scivPW1bxHo5JAC+8zjOaisX5q00Nz1wRkhb3FZT+DW79B
	 rahn+DN/ljoraeA0omGJx7ARUQqg+Ef5j3Ct7Krx9PU/QKEmTFhlD0wwXZdUJAzllNwyp
	 TCUjpNWyZTDinnAkRkRKuNHtnSqFiKvGjh0GtKqPZXkQBixGGKMZAwO4ibam4y2FTjA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hbMJRm12;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796474604;
	bh=DSvT5Kl+zO59WH56y4zB0IpmbZG9gHBVD8HIYB/mWSY=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=8N7h0KLr3RSipglNqeG2I20cYl7hbDrHoyisMqyo4KOvjFLI8O+7blNNJ1aUQK6fj
	 tuJ6hh9CecF+pbwS3oacSm1u+tN6CVkp+frv3bftFoep1sCw0onY6jH+V7A3qqyPvb
	 Fxc/Xcq0kMz0xy0dPhk1pkhnLhp0OeHJOJBJh14l7+4A4meXUtfbZdVbNfYE3uCarS
	 hp41Q14rxGS48BysgJjFC//DImYQ8//kNADd6eQFjAxENMGa3SO38C5xpMv1MWBM6K
	 Jv1NvC26wcOg5btFmFzQ8Dj19YE3NTkD7Q4WohwpT7nI4W4IFs/DwYrM1KCNJ/DHer
	 NqVM5xww22Weg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6C97960640;
	Sat,  5 Dec 2026 12:43:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A81DB325
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 12:43:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8686060640
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 12:43:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k0tJGQEiZHvG for <intel-wired-lan@lists.osuosl.org>;
 Sat,  5 Dec 2026 12:43:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DC78F6063F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1045"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com;
 envelope-from=36qyuawykd6yqatoeamuumrk.iusotzkr-coxkj-rgtroyzy.uyauyr.uxm@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=hbMJRm12
Received: from mail-pj1-x1045.google.com (mail-pj1-x1045.google.com
 [IPv6:2607:f8b0:4864:20::1045])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DC78F6063F
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 12:43:22 +0000 (UTC)
Received: by mail-pj1-x1045.google.com with SMTP id
 98e67ed59e1d1-3b40e7f4fa2so2426521a91.2
 for <intel-wired-lan@lists.osuosl.org>; Sat, 05 Dec 2026 04:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796474602; x=1797079402; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DSvT5Kl+zO59WH56y4zB0IpmbZG9gHBVD8HIYB/mWSY=;
 b=hbMJRm12t75qK1J0GQwotYe9h5bQFloKDKfLUBEgaB1XhsTm9gCbsMHN1KItXeW1mG
 8U9PTx/Z2OezTdcESAskyM2x7nsKgf8HY42gKJSzZK4li/PMcGLvWfBGqCHcziU/RTya
 CCTXd//TJqegmE/6BOABLRsbYkOA6OM+JnwnQJH2MVu6F+ExVEjHLjXEjZFfhHAWmyR4
 uoSNgX79Z8tLDwDG91XJRyUVsAfgRbWE2PfrUbjDo/jmhjPWYiXq3R2UM7oBc0cUfp/w
 y4e2fLqqp16mAF2BLwSxq0LjhirvGtzBO2nq/QiJlGzNrK42p8Jvwk3ANfjA4i6QXxPa
 Oc5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796474602; x=1797079402;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DSvT5Kl+zO59WH56y4zB0IpmbZG9gHBVD8HIYB/mWSY=;
 b=WdpVOASnCuvEt0SlSVNQ1xisy9RU9NBQbKoXdbbeaw2eHSn20DPQvV3GQ9Zdh8znZb
 S4k+su+jCVrxcC27X7w+zuQewqfFKLRKdemKSqqnIvRQbUkP00sx1q/jKqSFID+FK2XR
 5tbwd1JConls8TuEFpkjNW0ONj1IxgvsWVxFPZXu9CnKst/zAWW2UxoNlaKZB/icBx+I
 r5YtQzDzQR2QW0zIgW8AV7GVhOgQq/+V9FiUeO15H63QpnyskL1/JSS8R6TmeCSyD09Q
 v9ZnHGWGnGyrvJE43yBKXtKA90cbu+dlfG5IKu1gB8RIBaUZj6gGj/5s61gFatT2LPWN
 2LhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEJEBxVddjKA5nRH//Gfr1DgkIWGx71ASoY7r36L5I/PU1xZinORTNvoXfm9iFq2OnQVZ2LU9l9joUGKmtgmXw=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFay8MKT3x7rsnsPinxCMgM1Fgu7u/l/FvjC/YU3jY7pM3BaDtp
 JSXeXH0QsHbL8dLb/vZNirxK+YPfpnUYLNljb2guek7na/fwQLEpG0B04qjJmHPysJ6PaLIbsDr
 DtR9MGA==
X-Received: from pjbot10.prod.google.com ([2002:a17:90b:3b4a:b0:3b0:994b:db90])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4485:b0:3b0:b556:ba9b
 with SMTP id 98e67ed59e1d1-3b5e0653e51mr4432160a91.23.1796474601562; Sat, 05
 Dec 2026 04:43:21 -0800 (PST)
Date: Sat,  5 Dec 2026 21:43:08 +0900
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205124319.2264197-1-kuniyu@google.com>
Subject: [PATCH v1 iwl-net 0/2] idpf: Fix Rx header split overflow edge cases.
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
X-Spam-Status: No, score=-21.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two bugs on the splitq Rx header split overflow
(!hdr_len) path in idpf.

Patch 1 skips idpf_rx_hsplit_wa() when pkt_len is 0 so an empty
descriptor is not recycled twice.

Patch 2 pulls the IP and TCP headers (including TCP options) in
idpf_rx_rsc() before accessing ip_hdr(), ipv6_hdr(), and tcp_hdr(),
and computes rsc_segments from the TCP payload length rather than
skb->data_len.


Kuniyuki Iwashima (2):
  idpf: Avoid double recycle on empty packet in idpf_rx_hsplit_wa().
  idpf: Linearise headers and fix segments calculation in idpf_rx_rsc().

 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 45 ++++++++++++---------
 1 file changed, 27 insertions(+), 18 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

