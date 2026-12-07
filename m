Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA620606A324
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 02:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=YbPGhA6y;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L8RpRmiY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AFCB440613;
	Mon,  7 Dec 2026 02:52:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KQn0qoMlEmki; Mon,  7 Dec 2026 02:52:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 116854067D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796611977;
	b=V3Mh+nkyGaXuwEtJwPY4NP/FjsMHMfGYasyEN9Pu1U3VBAGNs9mX7513/ZV1YWyNDrLP
	 eWV3O1MGxhwhn0SbA1R4Fv4PyIV6wJfM/w8qHz/zu9x3mfk6INJnbnzXUnkWKxXcuk4oF
	 nxscRjmeRCUChuP99v5sSdA1vyprDNsBm0oAqyYolMnv7GwQB0L4XerUY/GtNJKfCGUxp
	 KwoBlNqdUcQLD8pJ2QC8DD9uTkz3x6XHGFgq4mFnAhzhGW8bI/o5OpOe+FiHz/n0i/Xyp
	 MK+XVw3rnQ9DPbJ6ihGaMcYgq5sABNdcRvJ9ESJVv8DtkfEBcmYDboTuC6hdPYdlYbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796611977;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=VJRQ75eOXKN/Dir+EaYrt+jDttQG2r1G5ZascmRPCMQ=;
	b=eNTq7/C/CY6FG9yaK5HMU+kU1DDS0Nuc2tIlZj+qBMHAa1Hi11qFPQhfRF2+OOJsbbcp
	 rvyDbTaWwBQ+UPVMtdiKxcU7gVWFUSkQTBIe2xanZUAXSOz2xYE2Uijay2gi/JWwzd4h3
	 CeJEY5iiwCfODkviMB9Vk6osPGETK0X3VeIrIQqlS02FIYOuWMEcGVT7lOfuN9ep6BhCn
	 XghgyOf03oeCP8PIsgCvK4vTxOI/Z6jLn0H0LmCzwlu7+TYQUtKgIKb4ymaWU9p9Z/alh
	 +eIQ1y9hACprlaINwr7uBTTm4vgWgP7O4VyksH1aKuzK+pMgdBa4/F0FvfXAxFRXo7w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796611977;
	bh=VJRQ75eOXKN/Dir+EaYrt+jDttQG2r1G5ZascmRPCMQ=;
	h=Date:Subject:From:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YbPGhA6yK1Qt+IMwM3N3r5ynCMYI5X5G6lUoGQUpVT1xVHwhq9SKDsT5q+gCPfv1H
	 PFyNfp2d3/ODnhy4eYVoRMBCV0w/VlKFyYMr/i4F0suC5S2Ag+NfXThaBmGCNtDaEf
	 LZpLrtXtek9S+rTcvagdsHPx3aUmAoD1lvcVghqIkTQmmf27XI5u8i5CwSjGukYei1
	 Xf4cTof3S8wuZphBbbHe+t/9W5JUDvBY5Khv8EueEHiNFvQqmVtx34JtWKbckYlTgB
	 NUrwd3F+rhhZCmqAGesbE9YW7v/UDDXvz4hr2cbx3Njmbpv/0kd1t6HwV7rDa04xIf
	 2aSPPlHa2Ipfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 116854067D;
	Mon,  7 Dec 2026 02:52:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 734E9B6C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 02:52:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 592406067E
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 02:52:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xU4SvRs1As7m for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 02:52:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 74A4360606
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1048"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1048; helo=mail-pj1-x1048.google.com;
 envelope-from=3hr8wawykd3wpzsn3zlttlqj.htrnsyjq-1nwji-qfsqnxyx.txztxq.twl@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=L8RpRmiY
Received: from mail-pj1-x1048.google.com (mail-pj1-x1048.google.com
 [IPv6:2607:f8b0:4864:20::1048])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 74A4360606
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 02:52:54 +0000 (UTC)
Received: by mail-pj1-x1048.google.com with SMTP id
 98e67ed59e1d1-3b4b76a2b95so3549579a91.1
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 18:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796611973; x=1797216773; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VJRQ75eOXKN/Dir+EaYrt+jDttQG2r1G5ZascmRPCMQ=;
 b=L8RpRmiYu4xNSfePrFyaSkJcs1qDmZ1YiTVKVq9RjYWh0EfRBvgPfBczxdlge0UlNr
 1HvIJPipaZrFY0TmU9XB5AlKsMUBdGHcZhakt3IL5c9WbGM8ErNOIFQ0Duq8oogRHC9C
 EGqpEVruqDkmf05Lq5imHXiha0urUgP/X4oaQZI6LycvrQvkQC1lnkzSqg6H+KXI/WeM
 P+tkQ2zO7J7cwWOjAFyfgCpCiXvWEAM3gsdM7CGcTSqw3N7NUnamLGP37vYODNqa67Rz
 eLxGRGIdQUwqBTDrlMaqFBrbUTSzLcrTAL7H7J0qw8ZbYGq+DTv6WiUHzEYYqowjCIor
 FsLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796611973; x=1797216773;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VJRQ75eOXKN/Dir+EaYrt+jDttQG2r1G5ZascmRPCMQ=;
 b=z5NsTvcfxTDK6N2eIRhoEKsp2n0OEMIBQuJvbAtH+X3gyZ5L0Mt4ZYDX6wrKa0F1LA
 BipYDsSQLDPYgWsaSBfnqp0HIPJ5FkzeiPA3cBcN5UdOr+lM896dFgpI6lmDJTJgyJMk
 YM/gaSfWGwGIg8pVMjMkaSLiiOLqmqNW/SLatB6xkO1ga4GW+MyEOkTpUzfklGfLoCf5
 XF4KHmF8sLrx4hyH1cVVJAGA6TfFySL9rgLm9LhXwU8xmt0X7VPFztTdj3usydT5eu23
 BXb1vWpEKfpI0igFhP7w6gIZ68rsb/jCBK/2y6T2Dg7H9sSA2vCb2127mqs4e7TfNhlO
 czCw==
X-Forwarded-Encrypted: i=1;
 AL+hErGo2bpG45K1gkaHqHWRBpqLPeMnhvBpV9XLg7c96NK0vex6JIKuKWcn4Pw4UkLCFzvwVQPOonZQyrsEmkEPEPU=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFOkTg5/9c1XE5D12hlU5sOmj9Q++Ky/uD1Lj7edZFiJFAB713e
 IOTz0m7KDNgvFosN+XQM8fqyKCGYanJ0s1U9tH8S3Mt0j2bqB5lYkdufvfmRdNR8JPy9cuvP1p3
 KxeRX5Q==
X-Received: from pjbqe8.prod.google.com ([2002:a17:90b:4f88:b0:3b6:1f9e:bb71])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2682:b0:3a4:b0f3:6597
 with SMTP id 98e67ed59e1d1-3b5e047a456mr8581083a91.0.1796611973471; Sun, 06
 Dec 2026 18:52:53 -0800 (PST)
Date: Mon,  7 Dec 2026 11:52:36 +0900
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207025251.1774574-1-kuniyu@google.com>
Subject: [PATCH v2 iwl-net 0/2] idpf: Fix Rx header split overflow edge cases.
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
X-Spam-Status: No, score=-21.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two bugs on the splitq Rx header split overflow
(!hdr_len) path in idpf.

Patch 1 skips the header buffer overflow path when pkt_len is 0
so an empty descriptor is not recycled twice.

Patch 2 pulls the IP and TCP headers (including TCP options) in
idpf_rx_rsc() before accessing ip_hdr(), ipv6_hdr(), and tcp_hdr(),
and computes rsc_segments from the TCP payload length rather than
skb->data_len.


Changes:
  v2:
    * Patch 1: Avoid incrementing hsplit_buf_ovf when pkt_len is 0

  v1: https://lore.kernel.org/intel-wired-lan/20261205124319.2264197-1-kuniyu@google.com/


Kuniyuki Iwashima (2):
  idpf: Avoid double recycle on empty packet in idpf_rx_hsplit_wa().
  idpf: Linearise headers and fix segments calculation in idpf_rx_rsc().

 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 39 ++++++++++++---------
 1 file changed, 23 insertions(+), 16 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

