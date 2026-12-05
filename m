Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B04606A333
	for <intel-wired-lan@archiver.kernel.org>; Sat,  5 Dec 2026 11:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Frf49jd1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzUUwozN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7DD356063A;
	Sat,  5 Dec 2026 11:37:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8m_7YGNF9WUZ; Sat,  5 Dec 2026 11:37:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C04646063E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796470657;
	b=mp133p+RYmXYVt8KJIXYWxXDvZg1yjEW2etlFyjdGTQTK47IaVxmCYS74BIGO9eTGYKU
	 QTRYqiuvHTJd98Iza3LFXTMMC0EcNlCwVEKhp+E3nRwHfp30U9J2abyMRJq3XHU4/gFgS
	 fRbOyXxOE+4BMcjRq3z+A83TDaLIMdcLoItIIAImBpfOfYgUtcma0St1lyE2ZBpSC/+UT
	 pQ7FvMnzywGkurTbeHSY7hU3pbep55fchjycyR5/IrXJqx2ISRRxtpqWO1oQts7ouOOyz
	 D6YHJJ9m8/NMpnDoKGSAOscCjHQHFN3ciPR0NrQwXSoWAyIhCVNdxZS2usvlJjlJN+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796470657;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+NL+jCiPcT90fTJ4+BbsCkAYpHlfSJ72yjX/Hv34nNg=;
	b=NzY/khwuKJt9PM2fVfTHJDvAtRCLJXD7HqsA2KY6S8r3szj3Fa9m74s6Lq4jJ4MqZ7Af
	 Q8nAQgnvU1ra5wZGwU6QNeK8Zjf4xx5vKgGVx8hkZg++nHRCihmmQaJaQO6c2Em2TEN4n
	 tPzXceKttXQo5oowg205cctoy2z+pltIyMeVJmf8KUUgdsjSiyJsX6vamV+5fpGujKHWT
	 gQbD1cjwDBkx8IHaR7cwcCfbgGbh9fZxQj7XTgQWIs2MqPrW0YRUdS/HFZeG9Qj3Skkpi
	 ZHe9eUenyYfAhVLZNjdxURvi674idDt9BsPv57BYhUwQyRI3aCMshcxJiU/BOMl+VIQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796470657;
	bh=+NL+jCiPcT90fTJ4+BbsCkAYpHlfSJ72yjX/Hv34nNg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Frf49jd129WWs4K7VgOCr1kYR0lrqC/ttEU7YUOvU2B9wbRN6Jv2FKHbsZaqEb820
	 v11ISq2Qq5A0jDJYu0iyq36Wq55RmjCkVH8KPIILCo1BrZtTD1f+Bs/nxnQShXMAEs
	 Ns9yc8xPvCbAXghIEOpm05Mn4glJFqQK9gciKcXqwDjZDbkvwduHo3ROdogVAq2GVf
	 n3kOf6rDCtN+z93zkkR1yQyHZtT1RMyTNNE74IqyJH0iuqaoGWIvrxB3+SvcJyIHGx
	 /a1nflJjKTwzZmPHV8oIj8vbnhOFQAQTlgVhYqaEH8w6dE/fPwrR45cUTA6EOds7Wz
	 Mg5BN/RLBZyJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C04646063E;
	Sat,  5 Dec 2026 11:37:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 679BBE0
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 11:37:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 64B77400AB
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 11:37:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tNBeRik2V4xf for <intel-wired-lan@lists.osuosl.org>;
 Sat,  5 Dec 2026 11:37:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9E7574006F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com;
 envelope-from=fxgsell@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dzUUwozN
Received: from mail-dy1-x1331.google.com (mail-dy1-x1331.google.com
 [IPv6:2607:f8b0:4864:20::1331])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9E7574006F
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 11:37:35 +0000 (UTC)
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-386ab9ab619so2948415eec.1
 for <intel-wired-lan@lists.osuosl.org>; Sat, 05 Dec 2026 03:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796470654; x=1797075454; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+NL+jCiPcT90fTJ4+BbsCkAYpHlfSJ72yjX/Hv34nNg=;
 b=dzUUwozNcuMSyzQnr5jHd9lp9kOYAOHPZ5Yt3iR6+vcaHxxcphQ5M6zjWkOpKwb4Ue
 ToEeII1huX1Db6trydnx/wdg6hh582/nUoIyKuUCObFbwiraWmJ1SjjA7V7U35SPNE1z
 fJjD77Ni5Tj8JoIOhmsub5+wkkO0+6BsOBm6YVd4lFgN4LC56dE2Mj9csXSZg9hJea2W
 nl3Pby5AmdlzMN69AKKJIm+Xf2lVvr0+CDinqZiXbvnO0mWkiqOqyF42GOSloV4P7Bc/
 aHAMMT/orl3ecsnzD/9TZLw2Og5AjaXB6CEdB3aNpMIF+2QWPLpNDwtWycCSSl5JtmKC
 uT6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796470654; x=1797075454;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+NL+jCiPcT90fTJ4+BbsCkAYpHlfSJ72yjX/Hv34nNg=;
 b=kzSWOBWu0QIK8uHOk1nin5BtgXq8IrrGogKKEb2iTiXYkmV28XbfpIlL10HC80KRBk
 P0/9VcSE1dYjhLfBjO9C/WGDFjwuAE6qpItNGvaVZgKLN0fCvtu+PnARcAZOr4O49vbc
 o+ilpNiGC0ut6pUIuej3hWroxcYxVJBjEdZodkx8Y8D7a7Ck6XdDmmfdk9Bygo5Lv+fA
 7H7WaZ3rYvLKdmpWGUdYm8oWx0nTvg71t+jZU7aUiskqcv9fNh/daiCayr6EtAuBr3sj
 2AceIm/C0qN08uCfR02U36YXe7OJLlu3kjDgofCp9GvAGmz78r79uZ0f/TVCjQ+cWxJS
 p2cg==
X-Gm-Message-State: AB4q+uFpsoXCrJjgPpRs++CiTGl2ndvOK606kJi3wxmGQ9lfIX9dEqAb
 JzDVOR367Zpap1XM/pJT7isbnOP08mdA9rkGh12YqWIa3pqito5R5G5BMj0ZW+hq
X-Gm-Gg: AZFdTZeq+kfimsLTHBcCQtee9AbwRNERcXpSzKuzR3gdDbgs+h3wmHQp54iCL4TZMA3
 KUpuDXN2tOrjYTvnhHux0CipNX+zkOpqSAZBBR7Raq7wfvW1kZXvt+SWCB2uBeXm7nUpW4Tpx+b
 8ond4vX2A779vsBfeST/ZE/ybBMF7TM61vmyUQuJTAb9f1zmqMP0kJkLkQAV9BdJMdozI1w0zI+
 QsfURKF1OKdWHKjH4leL9G0vq6fd4I+znRsdWTv94Rkhs0DsLOE2tFLbpLWtNjqc0OQN/yF1xUd
 W5sudchaTGeYnmvAdI1K9oA0xWxn9kQl7o+oFXgbjdGUiKgruFLU/3UfSOxjsH+7RnAvj5eCU+s
 VNAqy5UnPdWoAeXn8guJciqmEGB4U47a1qgu7SwFyoCfX4ZKhQdqaGyZo7ZrtegSXxAisw4IB2W
 ILp5yQNq9w5BdFGeHisLrQoTQOHjugChkbklGLPbPV4oUvtlgURJ5zrBJi+OtfPwnmzbnU38uGz
 8bfKUzSWmd+rXB2QcJtKYyzp/UCzCunXIqVCuVnwlAOt4aVg84FWAqjdWVVMKjA910yTcO4Hk89
 Nfz7zZyyWAQsWE0uymMMtAqlBXbn/7wdmlNNuLROIh9haCiH7Ww/AVAMSBi3GpMM1VTEuYaO3xs
 Dprw+yUIYkJGmIIz4uKlnMg==
X-Received: by 2002:a05:7300:4f24:b0:386:240c:19dd with SMTP id
 5a478bee46e88-387520b0356mr4925336eec.9.1796470654303; 
 Sat, 05 Dec 2026 03:37:34 -0800 (PST)
Received: from magnetar.tailcd130b.ts.net ([103.11.48.23])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875224312fsm18567758eec.26.2026.12.05.03.37.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 03:37:33 -0800 (PST)
From: =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
To: intel-wired-lan@lists.osuosl.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 =?UTF-8?q?Fran=C3=A7ois-Xavier=20Gsell?= <fxgsell@gmail.com>
Subject: [PATCH iwl-net 0/2] igc/igb: recover register access on resume
Date: Sat,  5 Dec 2026 19:37:08 +0800
Message-ID: <20261205113710.1833153-1-fxgsell@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a register read returns all-ones, igc and igb set hw->hw_addr to
NULL (igc also detaches the netdev). Only the AER slot_reset handler
restores it, so when the fault is not reported through AER the adapter
stays dead until it is removed and rescanned. Suspend/resume even
re-attaches the netdev with register access still disabled.

On an I225-V (rev 03) behind an AMD 600 series chipset switch this
happens about once a week: MMIO reads return all-ones while
pci_device_is_present() is still true. Config space taken after one
such event shows BAR0 and BAR3 reading zero with Memory Space Enable
still set, and the device's AER registers hold an Unsupported Request
for a read of BAR0 + 0xc030, the register igc failed to read. This
machine boots with pcie_aspm=off, so Linux does not request _OSC
control and native AER is off; nothing was reported and
igc_io_slot_reset() never ran. As far as I can tell a UR on a read
is advisory non-fatal, so native AER would likely only have logged
it. The same symptom is reported on other AMD boards with I225-V and
I226-V.

These patches restore hw_addr in the resume path, as ixgbe_resume()
already does.

Tested on 7.3.6 with the I225-V by clearing Memory Space Enable with
setpci for a few seconds to trigger the detach, re-enabling it, then
suspending and resuming (rtcwake -m mem):
  without the patch: "Link detected: no", register reads stay
                     all-ones, interface unusable
  with the patch:    "NIC Link is Up 2500 Mbps Full Duplex" after
                     resume, DHCP lease and traffic work

In both runs the suspend of the detached adapter logs AMD-Vi
IO_PAGE_FAULTs from the device, because the driver cannot stop DMA
without register access. That is unchanged by this series.

Not yet confirmed on a real event: after the one real detach that
was followed by a suspend, the BARs read zero again a day later, so
either the restore on resume did not stick or the device lost them
again. Recovering a real event may need the BARs checked and restored
at runtime too.

The igb change is compile-tested only (W=1, no new warnings); I have
no igb hardware.

This series was prepared with an AI coding assistant (Claude Opus 5.5 in
Claude Code), as noted in each commit message. Over one long session I
asked it why the NIC kept dropping off the bus and then to prepare an
upstream fix. It read the kernel logs and the igc/igb/ixgbe sources,
found the missing hw_addr restore, wrote both patches and their
changelogs, and wrote the setpci + rtcwake reproducer and the script
that captured the config space quoted above. I ran the captures and the
tests on the hardware, and I have reviewed every line of the patches.

Recovering without a suspend cycle when the device is still present
is a separate change and is not part of this series.

François-Xavier Gsell (2):
  igc: restore hw_addr on resume after a failed register read
  igb: restore hw_addr on resume after a failed register read

 drivers/net/ethernet/intel/igb/igb_main.c | 4 ++++
 drivers/net/ethernet/intel/igc/igc_main.c | 4 ++++
 2 files changed, 8 insertions(+)

-- 
2.56.1

