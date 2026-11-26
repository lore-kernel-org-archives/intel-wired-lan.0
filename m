Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27F9606A31C
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 16:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=YOkyJCWG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jUUQP9ll
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6DC92406D1;
	Mon, 30 Nov 2026 16:22:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6M4qjaeNGgcv; Mon, 30 Nov 2026 16:22:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7ABB440520
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055722;
	b=mwS49Q1+U9ZCFgm2so3ZJDmlg9AGbgO945Z2I2cD4Q6saeDlArS3BAm8SkItcVqgKwEp
	 FsbOXblg8bZ819RxljkWtRHxv4DxSeSDFzDe4WtFIYYRVmth6plmyvzZpNGedjRdqBxsE
	 Ev43BrbmyhNQu1UN3pRI3OHlkVOuZbXtEdFZA69C0KUKBo14fuVaPtfHRhhXRkxvTfmER
	 nRMR4/IrVDy7nex0lDc5qe4opNRuMUtEY7pJsBeG7cRwcHUyqhAQvXVKdRn5v2Bkx6mop
	 vHw2FV6ERchgMf/cUZkEApQD/h/qNXAmb/4nvqdP0Lp/0JhpnyB8tGVb1kKF/62uIGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055722;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=l7NCpvda8MMuYA8JXOi0QBtfmGs+f/+STbXx6K3E7u0=;
	b=ULGkufPd5BG2owaFDIE4Y1kX0k39vXjOWLGIJKUw8n98bAnml6x0Mhg2RvK/fZ3IbSvQ
	 TMwCaZOliBwNffTC/QWYda8zSf8Thi1B7qEX86df0W/dC8dBN+buNNNDgOQTqFsrKZRn6
	 ip7BNFIevSOormIT2VmmKzJrJf0aG70JfHEcXEWDrWm6fQ6yLrLSXo1IPV5vVbP4alb4e
	 MyVVCmMviiqII18tN0M9tJogs80ac5JvPazPSWYCEzVS7fYd8ULqB/L+1NpJcieLsZ+Wr
	 xRTpDWPz/4FOarT+sYUo6wdXYeCXiFPpWe2+nX4jwLFruDz57f9FuP5G/8vzjxpIX0g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796055722;
	bh=l7NCpvda8MMuYA8JXOi0QBtfmGs+f/+STbXx6K3E7u0=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=YOkyJCWGqo2/33mdX5EFGm2vExURwsZhPeKT2B7+BiyL34le4Tx70Q9jALVzVHSR8
	 yJNfk1mLKq6/Y0vL+efbuYGqCOB+tATqKSjpGqPc4b6p/Fkh8CHpMZZGtHqc28cDk3
	 VLS2yw1E3TIjVs11LqVpktatne+bVMqH0f/DLwKgoRGsh51kNoUM453y5HnnXyvGPw
	 fTEZZEGxKPS2AD/H+Kfr2hCTlugod+/0Xzl02lqt2lbXPcEM49wa7dkLkGnf3obbB9
	 aXldovHM760VYS5UmBz5eIdDPfkEGn9PBynV9pQw94mmt87IBY55++jMMYUSXevxr+
	 HkdpdHOTf7IKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7ABB440520;
	Mon, 30 Nov 2026 16:22:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D56CD1C9
 for <intel-wired-lan@lists.osuosl.org>; Thu, 26 Nov 2026 02:34:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C6D7F60725
 for <intel-wired-lan@lists.osuosl.org>; Thu, 26 Nov 2026 02:34:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wDQs39fFLITm for <intel-wired-lan@lists.osuosl.org>;
 Thu, 26 Nov 2026 02:34:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E71DD6062B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::f29"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::f29; helo=mail-qv1-xf29.google.com;
 envelope-from=soheil.kdev@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=jUUQP9ll
Received: from mail-qv1-xf29.google.com (mail-qv1-xf29.google.com
 [IPv6:2607:f8b0:4864:20::f29])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E71DD6062B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 26 Nov 2026 02:34:20 +0000 (UTC)
Received: by mail-qv1-xf29.google.com with SMTP id
 6a1803df08f44-91e7af9a67fso39467276d6.2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 25 Nov 2026 18:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795660459; x=1796265259; darn=lists.osuosl.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=l7NCpvda8MMuYA8JXOi0QBtfmGs+f/+STbXx6K3E7u0=;
 b=jUUQP9lleKMB7TkbNQQE9PDL4PQfZcZdYgLfRHUpGwc8C4zLtvWfsaADhDdQNJnUxR
 gJtCmz3W77HRGaqAe9DSKacS1VGkE3WVHjPW/9wffp6unHvkaVP0SP1QUgNtA6gOmBeK
 Gr2fo46NBlf+I2Vj1reUyusWCceAE1cnNPeQkKdHnIjcoRm5t4ylBRfe+0wLiG+Wt6fL
 dVUIs1X6394ZeDHNA0jUw68W52l8u+Z3H//SzBqk2fp2G/bnd4fsd0QT6TlPw5ZgjmO6
 F0ATmyJN8R58TMvLLAOdKT7UMXkGiNdDXO6LQW6kcylBhSP2eOXZ4ipL4L8w1r9Z9H8I
 H1zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795660459; x=1796265259;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=l7NCpvda8MMuYA8JXOi0QBtfmGs+f/+STbXx6K3E7u0=;
 b=FolJhGknLIXK0+eRW+dj1oQ18Q79W1sybOZUAynklc6/4G5vlMUzPrzS6OWEVpqEPV
 uruTXuOTOiLbh51lL+TR2kZSKG2CcR9sxH0J/jZYa8VJshQ+3RMpfclIy2KrwLfPK6CM
 IEFMQMisk7kA1dQGcTA2EcRoNmvabs99ypOvXun2+l2UszkXkJVd/g2KBiSPjEfykpxD
 Ry/h9wdGgVp7ems3nzPf4r39HwIRJDS5aDgFet3uF7Z6YuKTN8HOC2kYaTzbLSfYrhFF
 +R7jVBv8cetxFb9NX7leTbPoInfZ9Ui/5jvBgxBRkqlohV4ZXRgYIEEAMoaGzLfqAk5G
 6nsg==
X-Gm-Message-State: APuU4Z/adNH/8XBRJj8rjQOnchOH5Y2c6xr8PpQY3L1wvzFk16tsWoOY
 uxRZ6Cfjmz1IVBWReF38yn71SdDjXMytLH/VmKmESIEb9G4RXjb9c+Ha
X-Gm-Gg: AZFdTZefJPYRgw5X1bTj2p0Aylwypl7Kz37ap3A0KZBGDR9dEWgchLrNUmII7ccYpg9
 bFya254+ois3BMltIbzQxD9JlQNkYwzTf7bdULUqdRAvFyACe9SB1PgYyOchx+e6oPrPhO6tQEy
 5lq9qErva+MGCjdskLdWqE91yWbyEJ3yKV1Bu3vZQ6Lo9U6rI6ZPsTnLLwNHDjUgIWQCkEOF/zC
 z+NES7NB/3WIoZwBuRKPLDoSF+Itqh3bi6NYVOK3QVElKmcUw1dZkd10OXe6GCEJEOQwxYyYYdk
 /T4onnhCzor/oS3T8kHwGotu00GFMUTorG1FbsvKt35C7L7qa7DV+B2NWwMiPgLYgY5dKr/vgqA
 Igmg9tg5S1MQJ80NW2lqgrg8lfW1WA+ss8zqe0deXaYe19iLxuumkYODUn7vnzl/HuPM4ChOkix
 u21EC+GCyhyEUlw36T0jYNbT8F/Zx43NrMkYXwX5cDWH/V+cIdDsruoTA8c/ROoZm9XUlGPkPaA
 RP2ife8GSS6bm6/80u9C010S2fO4kCFQoxQgB26vNAn8qhmn+GpYFmYijzP0HfAC2ccryj4AtC1
 pUEgVFi6/+zq/xFFJdf9PymBZUkKfN63Wrqf8h7mfUuW3x/yZIKdig50rw==
X-Received: by 2002:a05:6214:202d:b0:921:7d6a:446d with SMTP id
 6a1803df08f44-9217d6a547amr65492956d6.13.1795660459540; 
 Wed, 25 Nov 2026 18:34:19 -0800 (PST)
Received: from localhost.localdomain ([153.61.196.242])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9213515f467sm176032416d6.41.2026.11.25.18.34.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 25 Nov 2026 18:34:18 -0800 (PST)
From: "Soheil Hassas Yeganeh (Anthropic)" <soheil.kdev@gmail.com>
Date: Thu, 26 Nov 2026 02:34:12 +0000
Subject: [PATCH iwl-net] idpf: report Rx overflow and length drops again
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261126-b4-idpf-rx-drop-stats-v1-1-ac492e92faa7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKOaB2sC/yWM2wrCMBBEf6XsswsmhIj+iviQy9ZGJA27qRZK/
 92kPs7MmbOBECcSuA0bMH2SpDm3oE4DhMnlJ2GKLYM+a6uUtuhNa8qIvGLkuaBUVwUv3huKFG0
 0V2jfwjSm9fDeIX3fmKnC4z/I4l8Uard21Dsh9OxymHp1yDu97z9XzEWInQAAAA==
X-Change-ID: 20261126-b4-idpf-rx-drop-stats-7bb4eded6d49
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alan Brady <alan.brady@intel.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 "Soheil Hassas Yeganeh (Anthropic)" <soheil.kdev@gmail.com>
X-Mailer: b4 0.15.2
X-Mailman-Approved-At: Mon, 30 Nov 2026 16:22:00 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 43b67308df98 ("idpf: refactor remaining virtchnl messages")
started copying rx_errors from the VIRTCHNL2_OP_GET_STATS reply, but
stopped copying rx_overflow_drop and rx_invalid_frame_length. Since
v6.9, rx_over_errors and rx_length_errors are always 0.

Add them back. Leave rx_errors and rx_dropped as they are: virtchnl2.h
does not say whether the device already includes these drops in them.

Tested in a QEMU guest whose kernel was modified to carry a test-only
emulation of the device that sets both fields: the counters read 0
without this patch and the set values with it. Not tested on hardware,
and no selftests were run. A kprobe on one machine (x86_64, 6.18-based
kernel) showed both fields of the reply at 0, so we have not observed
a drop that went unreported.

Found by an LLM reading the stats code while we were debugging Rx loss
on machines in real use.

Fixes: 43b67308df98 ("idpf: refactor remaining virtchnl messages")
Signed-off-by: Soheil Hassas Yeganeh (Anthropic) <soheil.kdev@gmail.com>
---
An LLM-based coding assistant found the missing assignments, wrote the
fix and the changelog, and wrote and ran the QEMU test. Built with W=1,
the driver's directory only: x86_64 allmodconfig and allyesconfig, and
i386 allmodconfig. Not run on an idpf device, and no selftests were run.

This restores the v6.8 mapping. The same commit added rx_errors, so if
dropping these two was intended, please say so and I will resend for
iwl-next without the Fixes tag. If the device's overflow count means
"out of Rx buffers", rx_missed_errors may fit it better.

Based on net/main.
---
 drivers/net/ethernet/intel/idpf/idpf_virtchnl.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index c89783966bae..bdbfd3d4e545 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -2503,6 +2503,9 @@ int idpf_send_get_stats_msg(struct idpf_netdev_priv *np,
 	netstats->tx_errors = le64_to_cpu(stats_recv->tx_errors);
 	netstats->rx_dropped = le64_to_cpu(stats_recv->rx_discards);
 	netstats->tx_dropped = le64_to_cpu(stats_recv->tx_discards);
+	netstats->rx_length_errors =
+		le64_to_cpu(stats_recv->rx_invalid_frame_length);
+	netstats->rx_over_errors = le64_to_cpu(stats_recv->rx_overflow_drop);
 
 	port_stats->vport_stats = *stats_recv;
 

---
base-commit: ef3e21c61baa74e39a49b75318bd4541562ec43f
change-id: 20261126-b4-idpf-rx-drop-stats-7bb4eded6d49

