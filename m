Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15AB606A335
	for <intel-wired-lan@archiver.kernel.org>; Tue, 29 Dec 2026 15:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wK51EP5p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/WCMrTz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 488EB606F8;
	Tue, 29 Dec 2026 15:07:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kpah2jMMSWeJ; Tue, 29 Dec 2026 15:07:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A4DB7606EE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798556820;
	b=TV0hDUQx2ZHoPua8TBzjULQvLCNsH2AF0Z/V9bzI9U3Qa7bGbDIcePB4I6WYucZeaEzq
	 Nk7ZxqxPw0Lm+3XPHgKSAJ4/K8mFERXZ7u6T9ewj9b3FgGt4jZMHUyxHOWIgBOG0W+2KE
	 Gc/lBitW5y6AVVqVEizYjxko9tSP3wubcyQdWlADlOjDdzdeaBcchwUMpkGR5UvRBqyna
	 0oKHazVy2hKe4bNYA6EiDVRvBB7IEscRZM/OHcinM6I0Y3OB2nb8M3+3rqjCLTfBHRY5m
	 CgDT/wlS7g+2TIDKYBoJMeitVUWNucLqXipwSbf40IdWf4pQvpitRnsstlEygkGq8uA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798556820;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=CqAvHaXCVsQHjtgOSFayrbpHJiEQ+1k6m2VvKBwonQE=;
	b=W1tqbr5LASqATxROdMnTYzlTFFtWLtylCUdNRPl+hDUYda55aMj0L43joIJ850GG5dCW
	 tDJC2o5pZuF10pjn0nW6M1wZUleGu1tPtfBOCfMB5PF6kQV8ns6wmMStG9vjpsl4U4ezS
	 dhvyI9kKUhSratSuv2tI7IbzHD5TVzFOSQmbn8qltGBbWIOdbsj8uPh4BBlqEdhRpODyu
	 mVREFuB2oAnnQslPar/ogRDkcefZWZjhc6Y+6Ypa8/qpaNHPRIzyF0EG6BQDiJ9dGB3a2
	 c83toL72dXArPIuGqoD8RDw8kbjpafjP/Wmf1jPJgEtEH/7exx0rWR/6sfLYSX13kgg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798556820;
	bh=CqAvHaXCVsQHjtgOSFayrbpHJiEQ+1k6m2VvKBwonQE=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=wK51EP5pvikVHZrJzIolTohhl6YMlLuV+Gy0wUMFjQwn8OuvgFwo3P8oRPo/jmju3
	 0pF4I1knFlhsA3e0oZaB/6DhOSUQKZLU80vG5vRhkVZveOvLJ1ZdSpknvIkEh4n7yR
	 wOGmFEiojhxvRMrqoJyx+k3eAtEjgcdwBPRkhc/i0h6xt+IuytEbPTD9sXWVLJ0/AD
	 AoTs9mBAZEUUCpMUO0/d/5u8I4qFexg7NkATh/ehYk6eO4GuI2g0YSZtBm2Yq+9sPw
	 SVj/d29mdSRCkWvL3q5SS8YouEtGXBwc/JKjPMkMp8ee3+3jrR3F59PHvimU8F1iqP
	 4TjK1FuJ/TdDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A4DB7606EE;
	Tue, 29 Dec 2026 15:07:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0267F1A6
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 12:43:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F0050400CC
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 12:43:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iLMfd3po8Mk9 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 29 Dec 2026 12:43:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EC35A4006F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12d; helo=mail-lf1-x12d.google.com;
 envelope-from=kudras3rdev@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=e/WCMrTz
Received: from mail-lf1-x12d.google.com (mail-lf1-x12d.google.com
 [IPv6:2a00:1450:4864:20::12d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EC35A4006F
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 12:43:04 +0000 (UTC)
Received: by mail-lf1-x12d.google.com with SMTP id
 2adb3069b0e04-5c5c708750fso3527657e87.1
 for <intel-wired-lan@lists.osuosl.org>; Tue, 29 Dec 2026 04:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798548182; x=1799152982; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CqAvHaXCVsQHjtgOSFayrbpHJiEQ+1k6m2VvKBwonQE=;
 b=e/WCMrTzQ7n+a0DRzP7VknEOeycOqWpob3VGz+xY6xhz7KVSSDDWr7dpUEC7kV8QIj
 jayj9ATLVZfBJMfwl17nBvKxEggkyksmwWWJomrHa1K3ZMPPD5jo9XtWRboSOgvDf0Jv
 KSy/q4J39fb2cI6lqjqoTr9z7IQm0eNdZcI8Rj6vK5Y7orkwQE8OAxWjkmPadlVuj6Zb
 kZJuw6IKigjrIOk9joniw6AQ/wY6ekbnpTtrgtkoSOsnbg5mSRri5gGsgQNyc5QeRXOf
 a44usIcNAqx0lagjHDDn0lm0ewh749/7y1IvScZPVP5d6frUo9bd095EYgk97mkatoGq
 eKMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798548182; x=1799152982;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CqAvHaXCVsQHjtgOSFayrbpHJiEQ+1k6m2VvKBwonQE=;
 b=Syl8LY8AZjN4QKW99q1mLym08ECvS7fka7T2lsoo/VgBlPo8KqhHC2CcCTpOkXh/qW
 mzRzp7IjuBP0JYyLS6sjcSVnX1+GEisFtfn6mfgTrCQSYITQMqHHYueBzLuNRKphhdtV
 MdnCUiKKjNHm8ROIb36xpdZTx6GCBbW97iiGq8SbwpOPdMYBIHALwbvZaU7ksEilvQZT
 0mw7D2h4neB6ozID4hBReey/yjZjsN53HSTQP3pOnTDGM/pOQ3j+cmdnuIbKxdyqlSmg
 ejwFvTNQqSyB/MnJumJfpwy4JIfTSgZusQ7ekMGZj4WduuHpDMYECss17Xg6F5hcv3h9
 X2ew==
X-Gm-Message-State: AB4q+uED4zvijzoxg9TJnmHBricYKemJn8kjV3Grd4gh8Cj3gXetl9a/
 OPv0smUfIbRJ+uXHujPCHsc1C9PubbukFLS6BkaiaY9bHFjA2orcI6fv3FOuM3FSxHO9ClK9
X-Gm-Gg: AZFdTZfIjacw338Jyx3P2suray7gJIb2etozGFhM83HgR1mp21YK+Igq3XzB7nbzoNn
 LzZ8kEKppDv7/gD+2DM+TArH+nzf77JujZBObB0arwnBxhNdu0Uzeu6Vu17fT/VNrrRp+zPFoCy
 w999s5hhdIqrzIQ36qJWDSEt9KyUtXhqnexVt3uvUBe8n7GvECWRQl3EY4OSOv5IynAkLRlcx1H
 lr8+iY1mmmoqV2hEsBa8jJ4aqcmvLs0WCFS3Yaa/Qsqqf67CsttWzDP9/FoIZLFqTJ+Zgt+hcJh
 5G4N3DamEaohKpMhzhIOKgzuTco3/5nREXW5luZDKyKmcGlkQCnx5l0mhPTJiUKCaBiJg9GKJKZ
 dWNKaCaLOenPIP6Lyazc0W+rBI0GCi41pP1mwZ0wAk54XqxK1B4f0Jw/k+94OMYXfJ3LSdfyB5P
 kXk1hciMO1b8I8n6H5tmydnVDmwwdoD6IYMqlLGgoE4cYxnM+iiXBHsJwyRwPTcbpgBQrnpzHiD
 uY6rqvsvysvsGPdXZt2VOVugbHziZO34BBUittIA5pd1e34lo65wEstFWaCtrbsIhmRP6p4kPci
 4C1cSS/XZtUjMP8sJe7NVSQSLdVfdioWYkJjdbX65bIMJzw=
X-Received: by 2002:a05:6512:3a8c:b0:5c1:5978:863e with SMTP id
 2adb3069b0e04-5c5a40138edmr8022496e87.61.1798548182151; 
 Tue, 29 Dec 2026 04:43:02 -0800 (PST)
Received: from pop-os ([185.229.191.36]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5cef219dasm3266557e87.57.2026.12.29.04.42.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 04:43:01 -0800 (PST)
From: Dmitry Bulakh <kudras3rdev@gmail.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, netdev@vger.kernel.org,
 linux-doc@vger.kernel.org
Subject: [PATCH iwl-next] ice: document minimum Rx and Tx ring sizes
Date: Tue, 29 Dec 2026 15:42:25 +0300
Message-ID: <20261229124226.74812-1-kudras3rdev@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 29 Dec 2026 15:06:58 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

While validating network configurations on an Intel E810, I found
that ethtool -G rejected a request for 20 descriptors. Neither
ethtool -g nor the ice documentation provides the minimum ring
size, making it difficult to validate configurations before
applying them.

Document the 64-descriptor minimum for each Rx and Tx ring and explain
how ice rounds requests up to a multiple of 32. Show how to query the
maximum and update the section title to cover both directions. Keep
the old section anchor so existing links still work.

On an E810-C running ice 6.12.105-tk.373-default, ethtool -G rejected
63 for both Rx and Tx. For each direction, ethtool -g showed 64 after
requesting 64 and 96 after requesting 65.

Built the networking documentation and checked the rendered section.

I used Codex to review the ring size checks in ice and draft the
documentation and commit message. I verified the behavior on an
E810-C using ethtool.

Signed-off-by: Dmitry Bulakh <kudras3rdev@gmail.com>
---
 .../device_drivers/ethernet/intel/ice.rst          | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/Documentation/networking/device_drivers/ethernet/intel/ice.rst b/Documentation/networking/device_drivers/ethernet/intel/ice.rst
index 928ebd6c8..9acc941a3 100644
--- a/Documentation/networking/device_drivers/ethernet/intel/ice.rst
+++ b/Documentation/networking/device_drivers/ethernet/intel/ice.rst
@@ -1197,8 +1197,18 @@ optimization is required, we recommend experimenting with the following
 settings.
 
 
-Rx Descriptor Ring Size
------------------------
+.. _rx-descriptor-ring-size:
+
+Rx and Tx Descriptor Ring Sizes
+-------------------------------
+The ice driver requires at least 64 descriptors per Rx or Tx ring.
+To check the maximum ring sizes for the interface, run::
+
+  # ethtool -g <ethX>
+
+If a requested ring size is within these limits and is not a multiple of 32,
+the driver rounds it up to the next multiple of 32.
+
 To reduce the number of Rx packet discards, increase the number of Rx
 descriptors for each Rx ring using ethtool.
 

base-commit: 2d73360eb25127100aa6067cec588800b6b83b67
-- 
2.34.1

