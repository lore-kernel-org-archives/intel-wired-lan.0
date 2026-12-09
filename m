Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8F7606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 16:21:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=X2b0nyGl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oreGwCOd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3DA5881110;
	Wed,  9 Dec 2026 16:21:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vVJhiRf1uQwz; Wed,  9 Dec 2026 16:21:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 94F618113E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796833305;
	b=MO2gefxjZLZKf8694YW4NewmmNmXfyeCZGIiFAxIhWLvHNveKJhO1j+5umbSZTDkdO4r
	 ORMVkw/Ml43PFMZtiQ8oO61iaWV+OG77wh8+R86Pk5XkaW9SxJm4Lzpw7jn4yeK8EtzWQ
	 G32lX1R81MTydgqPNV2uxLTO+iJVnZMfSuECCaHcfCcejwh09KZAEKRxnOCGc+TzF+2eY
	 3RnExiV7+eYmhrf6pIl1hbCKio96AbWsSxXv2x3HEeHz/0n1wSPV0dVITahfKOfgjEa3U
	 el2IU5GxbNcpu5BE8sLR4zHqQjXj4Umnlmw8Jko+ClZs0LH+6NnV8jC7F7RubI1GAuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796833305;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Vqovc+Qkrjy5cmkxHnUojxgByTVpQ8KyaccJMpJ0D7s=;
	b=ZA8tOZRPdrE1XWopJb4Y/VRi2wZ/W9shYumx+/GwyUOogW/4AUzoB+M8Y9+WcaQ02p7J
	 7kyatVJJdtoSqJ0nC876ZS2S3JXPjVhaAr4kZshZoCekyojmqh4zlTk3r7Kw1yo/RMzJb
	 4U0eUjniLNLmFMwBRTvK/IR5Khf+xO8/91RA8WXSdrdXJjotDJoDmpDAr23Bhgxn2KO8r
	 Vm0nxi13Nsi5LU0wIZgS9IJdMtGqxtMhk6DcbbVbf1BT9S55GTI+nDZaaXsaxHkSo+I/L
	 8D9ytBgi8aWVP2dwkvTghFRjEcHXIElTKdtycuWHPX+NmXw00+v1ateIc3YtZcwd1+w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oreGwCOd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796833305;
	bh=Vqovc+Qkrjy5cmkxHnUojxgByTVpQ8KyaccJMpJ0D7s=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=X2b0nyGlQDCkp8EHkWoACDltt6NGOcpMM8uiqSXC16wf9Lu6mEdPp2wRY6dH0QxWd
	 Dsvwh/kxMdqwnZh/NHYCgJH2WvSgNlZ4L3rH6gI3Jj+ZpLTQQ4ot+rfXfJXlY+95/5
	 Ziss1vIJ7TDlYKlr4jF1rvTXokOpRmxmBo9e9msoMsviGLa2W9O1+lPA8DUzTA5TXb
	 lCcTQqr1p6K6JZhWTYn4ranDqG1h+SmEluc3lQnSaZbA70USZM9nv6rTFBWTMGZHlk
	 Qc63rmvQJdzkfOFw4euFGkU0yHVGyda6Cl+1L3h1+leYYn4zYms5S7yLiQuS5ydGcy
	 yCLnD720EQ8CA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 94F618113E;
	Wed,  9 Dec 2026 16:21:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 811DA4DD
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 09:08:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7292180C38
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 09:08:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YLGOKHRwjT6S for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 09:08:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AE91080BD1
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com;
 envelope-from=reat.xyz@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=oreGwCOd
Received: from mail-dy1-x1334.google.com (mail-dy1-x1334.google.com
 [IPv6:2607:f8b0:4864:20::1334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AE91080BD1
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 09:08:14 +0000 (UTC)
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-385d8a00598so868500eec.1
 for <intel-wired-lan@lists.osuosl.org>; Wed, 09 Dec 2026 01:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796807293; x=1797412093; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Vqovc+Qkrjy5cmkxHnUojxgByTVpQ8KyaccJMpJ0D7s=;
 b=oreGwCOd4Y+iH+lbA1KcvpHsBZPUMigaCvIe0va7im3mNvDj97ylmiLSRjH/jY5Yhd
 Ns04xtJ1a9Rowi87aQIUEbkCsLxQwrNhqQGraBk6yIDde1Px57VCNikh5XULUPExEwHA
 EJcfyjPJzdyLERl1QrduCfXCPguBnJXvcgBVvWZyJ+w1xh17uQrFBgmn+WiVXeOt5r+2
 l9E7YsizBCGIyB3LMfmAa1Cue9nW48YR0L+xh4XqGN9iPzM7DvDp9/CgWgjwbIDO7Hn2
 AwqKZB3aYeWG2OGcBJU3oasbvHg8UcNb8IOIHlAc1qbp3iTHZlrNLgP0LB3S2hJx3PJq
 0Q7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796807293; x=1797412093;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vqovc+Qkrjy5cmkxHnUojxgByTVpQ8KyaccJMpJ0D7s=;
 b=py4NXMdkkMKwwCd7SkI1+7dphRpleu9/6eFW5JcEvHqLjFBLY25K9hoxZfGaP/qjLk
 v0y8nnkeW9iy/Gu3zXQ/gD/mXA8F/N9MxWMQsbx6VylNrv8oH8RuQ/Gv26+WAk/7AhLT
 SYwhfscO8YlpeAHusmMR4uJLEaMHbA8+P3JBTZcHDTb7PkUaak/0xRSMv16yhS812jQm
 adllqh4RTg1qwPpwj2rtOpMStzwlUxPv5WvtpssV2w5diWdxvn96SlU7MyZPJKNkgd3Q
 BTyEJEez596pBj4FbI3haPOUr13RGroHGnjzHFOmhRUqtq543keBDuJ5zaRbTXoNqft+
 F3PA==
X-Forwarded-Encrypted: i=1;
 AL+hErFzZEia/U/D6ucvKZQOeGJVs5YBBWgxIJrQkhIDQA2szFh+ClwboGws2s4WblHmsHnS24cn9IJI3YbolE6oig0=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEujDA17uS33pFDM0f4BL2ephcjZg/zilpAtzVxjLPxu4Ak31i5
 Lcw+Y83lvWDAz1nIUrS2qQXDPpvpmYMxctXhhINrnG6v/HUNAfWoM8vU
X-Gm-Gg: AZFdTZdVEcFBV6n17wfF9FQv3CXrWCXzXmRbZor5q4N62RT6Tuc5wU/DelzrdFq4qAm
 XnMEJ7Pf8TqosD839rgL9SYEnG4aQWUquavvv6GpbTlz/MuKNeRNxg/3Ju+FiimZsPknGsbyT3K
 AVgIJszJ1XvC1jil7ycZcVFxtlMAHJ2XNgknC9NCyWH0eaLk4kzZqxuwXa6m1k7pTYv7FpaoVzf
 zPeZFJ69i5hA0SWBgUz0SnMuKN9wzzxZOrLBFuube50McJbJY3+5bnKezWLaCUt1tMhPRXHXFaT
 A58YX7sEGl3S9d6arHlJ/JYH4l/x8NVQTAmuC+RT85gzQAy7MXqElLxIVLH62KguISjrz2ftkSE
 +urci50t5ILAsOUQWJ2pKqbkePBtAP1Cr+7QZyWgogu46jSbet8NHIDKxQSXbPpvY4rvPsIqTfR
 M6zyLGnVH7IPsHw05/qKiXmr+c/Sep7YoXtApym1UyuxJdf5g5hqEdQCqgIZr3258kqCoPWbWBr
 tINOIgCq/rtkllmJPpavptkxBMP3nJaEDMLRBXaAJYUwZVUlxa4HSyJpOBQYosagTDK4tJD3jpQ
 ZUfayEiltk4bJpL2+gZzG8qgRAEfqxCQ3INKnAtXtCHoDrvQnq9TvtMl2jBsUf3V9UkxS7OLGbp
 tjLNSM3dhY0AlUBpvYbu0vo8nDWyMH+WB3az/RlGwgA==
X-Received: by 2002:a05:7300:ea90:b0:386:ad86:21a9 with SMTP id
 5a478bee46e88-389bc32a593mr1914026eec.13.1796807293185; 
 Wed, 09 Dec 2026 01:08:13 -0800 (PST)
Received: from localhost.localdomain (67.230.180.120.16clouds.com.
 [67.230.180.120]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef6af15sm6357507eec.11.2026.12.09.01.08.10
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 09 Dec 2026 01:08:12 -0800 (PST)
From: Reat <reat.xyz@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Wei Liu <liuwei_sj@live.com>
Subject: [PATCH iwl-net] i40e: hold RTNL lock and detach netdev in
 i40e_shutdown()
Date: Wed,  9 Dec 2026 17:08:03 +0800
Message-ID: <20261209090803.13115-1-reat.xyz@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 09 Dec 2026 16:21:40 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Liu <liuwei_sj@live.com>

Commit dfc4ff644674 ("i40e: don't hold RTNL lock for the entire reset")
removed rtnl_lock() around i40e_prep_for_reset() in i40e_shutdown().
Although commit 5cba17b14182 ("i40e: hold the rtnl lock on clearing
interrupt scheme") later added rtnl_lock() around
i40e_clear_interrupt_scheme(), i40e_prep_for_reset() remained unprotected.

During a forced reboot (e.g. "reboot -f"), userspace daemons such as
netplugd or concurrent "ip link set down" commands can still invoke
ndo_stop (i40e_close()) while i40e_shutdown() calls i40e_prep_for_reset()
-> i40e_pf_quiesce_all_vsi() -> i40e_quiesce_vsi() -> i40e_close().

Because i40e_vsi_close() only guards i40e_down() with
test_and_set_bit(__I40E_VSI_DOWN, vsi->state) and then unconditionally
proceeds to i40e_vsi_free_rx_resources(), both threads can concurrently
clean and free the same rx_ring->rx_bi:

  BUG: kernel NULL pointer dereference, address: 0000000000000020
  RIP: 0010:i40e_clean_rx_ring+0x6e/0x160 [i40e]
  Call Trace:
   i40e_free_rx_resources+0x12/0x80 [i40e]
   i40e_vsi_free_rx_resources+0x35/0x60 [i40e]
   i40e_vsi_close+0x4f/0x90 [i40e]
   i40e_close+0x15/0x20 [i40e]
   __dev_close_many+0xa2/0x120
   dev_change_flags+0x26/0x70

Or in the reverse race order, the reboot thread itself hits a double DMA
unmap warning in iommu_dma_unmap_page() followed by a NULL pointer
dereference in __page_frag_cache_drain() from i40e_clean_rx_ring(),
leaving the system hung during shutdown:

  RIP: 0010:__page_frag_cache_drain+0x5/0x50
  Call Trace:
   i40e_clean_rx_ring+0xc8/0x160 [i40e]
   i40e_down+0x1be/0x1f0 [i40e]
   i40e_vsi_close+0x88/0x90 [i40e]
   i40e_close+0x15/0x20 [i40e]
   i40e_quiesce_vsi+0x34/0x50 [i40e]
   i40e_pf_quiesce_all_vsi+0x39/0x60 [i40e]
   i40e_prep_for_reset+0x57/0x150 [i40e]
   i40e_shutdown+0x9c/0x180 [i40e]

Fix this by acquiring rtnl_lock() before detaching and closing all
associated netdevs and calling i40e_prep_for_reset(), holding it through
i40e_clear_interrupt_scheme(). Calling netif_device_detach() and
dev_close() under rtnl_lock() also ensures IFF_UP is cleared and
netif_device_present() is false so subsequent userspace up/down requests
cannot re-enter i40e_open()/i40e_close() after rtnl_unlock().

Fixes: dfc4ff644674 ("i40e: don't hold RTNL lock for the entire reset")
Signed-off-by: Wei Liu <liuwei_sj@live.com>
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index abbc71e..56aa069 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -16581,6 +16581,8 @@ static void i40e_shutdown(struct pci_dev *pdev)
 {
 	struct i40e_pf *pf = pci_get_drvdata(pdev);
 	struct i40e_hw *hw = &pf->hw;
+	struct i40e_vsi *vsi;
+	int v;
 
 	set_bit(__I40E_SUSPENDED, pf->state);
 	set_bit(__I40E_DOWN, pf->state);
@@ -16599,6 +16601,18 @@ static void i40e_shutdown(struct pci_dev *pdev)
 	    pf->wol_en)
 		i40e_enable_mc_magic_wake(pf);
 
+	/* Hold RTNL lock across netdev detach/close, reset preparation, and
+	 * interrupt scheme teardown to prevent racing with concurrent
+	 * ndo_stop/ndo_open calls (e.g. during reboot -f).
+	 */
+	rtnl_lock();
+	i40e_pf_for_each_vsi(pf, v, vsi) {
+		if (vsi->netdev) {
+			netif_device_detach(vsi->netdev);
+			dev_close(vsi->netdev);
+		}
+	}
+
 	i40e_prep_for_reset(pf);
 
 	wr32(hw, I40E_PFPM_APM,
@@ -16611,11 +16625,6 @@ static void i40e_shutdown(struct pci_dev *pdev)
 	    !test_bit(I40E_FLAG_MSIX_ENA, pf->flags))
 		free_irq(pf->pdev->irq, pf);
 
-	/* Since we're going to destroy queues during the
-	 * i40e_clear_interrupt_scheme() we should hold the RTNL lock for this
-	 * whole section
-	 */
-	rtnl_lock();
 	i40e_clear_interrupt_scheme(pf);
 	rtnl_unlock();
 
-- 
2.54.0 (Apple Git-157)

