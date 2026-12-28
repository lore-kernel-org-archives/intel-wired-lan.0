Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3177606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon, 28 Dec 2026 22:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=pLyDYYSq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B985E40497;
	Mon, 28 Dec 2026 22:58:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JTn7Jydvb1ex; Mon, 28 Dec 2026 22:58:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 236B0404A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798498687;
	b=Pn6V1qg9EToxL41TO/xUvIsQA8VtMc0z2gC5qOd/MLHHEM/ZS4yj7Zml8nyXSM7dwKUk
	 agbHbwyuwF4JStNWfv0Bq2zkxxWjiTqUNeCL9j+R0DgZDLNn6tn+x/7iJYlznn/sGbnrg
	 engnjuFFevDkT+W4lizLFQsAazBgHVW+lOTs5UlOqhaLc07m8mfLKDWN/vMED7A22NtqT
	 mLTT8PlKOq/SZciD+KwYAMJzztPAbfpwiBidXIdBVBpp7CiwBt36h5H22BlqvFL1ORzBy
	 M/vlcjOoHzOgoCKCzWJ2neESWizDzitF2PkCqQ72oja8MrVDleikuXYFzAdXF1jpzDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798498687;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=4pRBpHWz4xcLta9R0qw+l2IVZ5WPx0noH6Gf0VZ7i7Y=;
	b=Z4mS6Lqi9hXGkhBB7MCElBYFzps4PqiVRxQZ4luwneqh8XATERnEjrwdSTmT/o2F9kI1
	 imZSI1S6qEbrRaE5dqjW65xbfj3jqSXdEwkYXPtt3sKgMRgMA7V3CruBVMGI7wFmuhjhs
	 GksKJ11jL36IeQuUeqq+tITWieWUGaRB+r2vsYGYk1ndC3in1nSjr/ki6kKh5paIAXJeS
	 gwM1/ne382phYU4/+QPevPHv1/4EaAKVWbrg39nwKQSmTZiDIQKopy776UuSe8vwHZG0g
	 Z55PgE9G0aoJV1np7IJFKcUGN8bW9iKZBJ3ucJbp8snRawD7T0OCie1th8sOp6Jlwow==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=telaak.dev;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798498687;
	bh=4pRBpHWz4xcLta9R0qw+l2IVZ5WPx0noH6Gf0VZ7i7Y=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pLyDYYSqjFrp7ZrGvbFMPLGk5rSqoKDMHMn4jExfa0iEVhh9eCYJwTfKQjQ9TTg6n
	 BHMKS6prZHeEwQ1i6GhMPfphSulMbWPSIzvEYM3bRUMIQxWEjWd+d/2kOVI4tTQjlV
	 ZU4k3ra00ADg6505fd/T2IEyA2iMINxjQ+zHqdmyFw8Q/BNtJBte3PWojDdmJzAftM
	 Kp4FT7y7Old8lX+Gf8eLyURcpJIThrJ2/LA1MPxJDZc97vqtBMtelP29INWKU45ZZK
	 M2EmZNxv4q6PuGsYMj5Cw4/3t+qoYfAjvM/07+UskdLJ3C5HUo4sx5accZDPKGERK5
	 Beo9Qs429nezQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 236B0404A8;
	Mon, 28 Dec 2026 22:58:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 88DCB237
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 22:58:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6E60340434
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 22:58:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Af8fiaVQpIbm for <intel-wired-lan@lists.osuosl.org>;
 Mon, 28 Dec 2026 22:58:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 87D7640497
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=74.125.224.41
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=74.125.224.41;
 helo=mail-yx1-f41.google.com; envelope-from=jttelaak04@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=telaak.dev
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com
 [74.125.224.41])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 87D7640497
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 22:58:03 +0000 (UTC)
Received: by mail-yx1-f41.google.com with SMTP id
 956f58d0204a3-68264140deeso1052443d50.3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 28 Dec 2026 14:58:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798498683; x=1799103483;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=4pRBpHWz4xcLta9R0qw+l2IVZ5WPx0noH6Gf0VZ7i7Y=;
 b=dSER7ZI67htxkTnzamYhAWevHb+iHlqqSwKmxzavthBIzdWuLXBqihHsUpPnole7Ju
 UMmMr92NQuITBB252+T6uVsjjIYrrnCv4aDYWAdZA/P8aXczEXVdwZQrQBqrRVAHN+Ra
 t0xQaLT+m/NqTUz0Syf7JYAH88kaGwEasEvEsGmKu3FdmZkk1vn0IFq+4XRaRkl+bus7
 Ggao/SkQos3BEQ6j82mVMCZSDMDt19Y6xdW/g+2zfdGeZnzUgtesvoviSLhQPI4PYCHT
 vXIb8aPZEVJ7NL5UQxkixVJeSmIUmZdGaOPehg825G2oFX1dDb6PNORfaHwCpoMP/5V8
 5t1Q==
X-Gm-Message-State: AB4q+uFnSFWr6SQjNn/gXcSN0deBrRs1i4zHIim26ePyzDhd5WuEX5H7
 J0g5Iifzec+XriFhzd9srFZsPk9S7PMuGlrHGHwjM/6jMkvxmOP8Gzu+
X-Gm-Gg: AZFdTZc6QGEgKXFJrOlAmWRJPTasb3TzsnG1X1HsMsl1GzO22rvI5Z+pEGbw0CDKr7s
 EG7govkAJ2kFdDK/fmmsLiQ9UI8z1hjMO7jXVs7G2ZfolegZYrlZDIR8LbErQsmEVqOhtCYqNfS
 YSLcSHXsphOvBRqKm6yhUgeiZg0u9HZ4kdiJ64ps9vV2zO7D/bW3zqAttTNIZleAVBuzHANHpky
 n0XvlMfQ3wHoZ2XvQ4Pg18LVjrGs3cXjrVXxIVbr+2Efnv70fyJfF2Jz3me/q87Y993ELImdR/U
 lwXzcGUx7Teaq3V92xTEtLCaeyNrYGXi9XdnP5BD8xbivElqQIBBCVj/rKiAjlbmN/WUQV9zMFH
 D9Yjs/lQozYiXMDM1gtPmhDXyUU6iJOT8eAZ6KF9aQz3wKUs5WSMjV+p70fOb7oXBJ9F3vKeEVE
 AxCanm1h3j0st4lJSgsOkVTVHHgMjTysoICqKAY26k7ZfRnB4kLXcp9mKX6biCrmShIMsDH0RaP
 Y5fJnYugf8qVPM2+u1yPQNi0RRj2atlSgZ8UeXfadeeovx0+TZrbOA6w7EP6NEdqGSs6qsZbN6i
 udobeIhtapHWE+rZhQ4ElwcOaQo+hunu6SNB3xzj11dwpQ2lTbD0qLz9qVhjkprOYmsbw24k9MB
 GYtCHKMYdqjsFbvtalvCvo175VlCeVJeLh+vYnDHMDUAFMNGH7+eels0c5WAhLoq0Y1wzfH7IZ9
 e3ekD0254rHzVhBFtDoq+V/A/t7cEAIg9mfk2swAB3OerPLlOu
X-Received: by 2002:a05:690e:12c3:b0:682:64ef:fd5e with SMTP id
 956f58d0204a3-68264f00303mr1385116d50.63.1798498682876; 
 Mon, 28 Dec 2026 14:58:02 -0800 (PST)
Received: from
 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa
 ([71.68.170.161]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d94e62f0sm12902076d50.20.2026.12.28.14.58.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 14:58:02 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Date: Mon, 28 Dec 2026 17:58:00 -0500
Subject: [PATCH iwl-net] e1000: fix RTL8201N 100 Mb/s detection on CE4100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-e1000-rtl8201n-100mbit-v1-1-824037771309@telaak.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXM2wrCMBCE4Vcpe+3CZtESfRXxooeJrtQoSdRC6
 bsb9fJjmH+hjGTIdGgWSnhZtnuscJuGhksXz2Abq0lFW6fqGU5EOJXJq7jIVbfeCu9lBwQXvG+
 3VM+PhGDzL3wke08cUej0H/Kzv2Io3yyt6wfhF6sjgwAAAA==
X-Change-ID: 20261228-e1000-rtl8201n-100mbit-905eef1f8864
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Jacob Keller <jacob.e.keller@intel.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>, 
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

e1000_config_mac_to_phy() reads the RTL8201N's BMCR into a u16 and
tests it against RTL_PHY_CTRL_SPD_100, which is 0x200000. No bit of a
16-bit register matches, so the MAC is always forced to 10 Mb/s. When
the PHY negotiates 100 Mb/s, the MAC and PHY disagree on the speed and
no frame gets through, though the link is reported up at 10 Mb/s.

The RTL8201N updates the speed and duplex bits of BMCR with the
negotiated result: it reads 0x3101 at 100 Mb/s full duplex, 0x3001 at
100 Mb/s half duplex and 0x1101 at 10 Mb/s full duplex. The duplex test
already uses bit 8. Test bit 13 (BMCR_SPEED100) for the speed.

Tested on a CE4100 board with an RTL8201N: the link comes up at
100 Mb/s full duplex and passes traffic.

Fixes: 5377a4160bb6 ("e1000: Add support for the CE4100 reference platform")
Signed-off-by: Joseph Telaak <joseph@telaak.dev>
---
 drivers/net/ethernet/intel/e1000/e1000_hw.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/e1000/e1000_hw.h b/drivers/net/ethernet/intel/e1000/e1000_hw.h
index 95cdd17134e5e..278233e3fded7 100644
--- a/drivers/net/ethernet/intel/e1000/e1000_hw.h
+++ b/drivers/net/ethernet/intel/e1000/e1000_hw.h
@@ -2902,7 +2902,7 @@ struct e1000_host_command_info {
 #define RTL8211B_PHY_ID    0x001CC910
 #define RTL8201N_PHY_ID    0x8200
 #define RTL_PHY_CTRL_FD    0x0100 /* Full duplex.0=half; 1=full */
-#define RTL_PHY_CTRL_SPD_100    0x200000 /* Force 100Mb */
+#define RTL_PHY_CTRL_SPD_100    0x2000 /* Speed.0=10Mb; 1=100Mb */
 
 /* Bits...
  * 15-5: page

---
base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3
change-id: 20261228-e1000-rtl8201n-100mbit-905eef1f8864

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

